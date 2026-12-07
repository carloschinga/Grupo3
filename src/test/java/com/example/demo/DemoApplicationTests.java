package com.example.demo;

import com.example.demo.config.DataSeeder;
import com.example.demo.dto.AlumnoRequest;
import com.example.demo.dto.AlumnoResponse;
import com.example.demo.dto.MatriculaRequest;
import com.example.demo.dto.MatriculaResponse;
import com.example.demo.entity.*;
import com.example.demo.repository.AlumnoRepository;
import com.example.demo.repository.AnioEscolarRepository;
import com.example.demo.repository.GradoRepository;
import com.example.demo.repository.SeccionRepository;
import com.example.demo.service.AlumnoService;
import com.example.demo.service.MatriculaService;
import com.example.demo.service.PagoService;
import jakarta.validation.ConstraintViolation;
import jakarta.validation.Validator;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.time.LocalDate;
import java.util.List;
import java.util.Set;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
class DemoApplicationTests {

    @Autowired AlumnoService alumnoService;
    @Autowired MatriculaService matriculaService;
    @Autowired PagoService pagoService;
    @Autowired AlumnoRepository alumnoRepository;
    @Autowired AnioEscolarRepository anioRepository;
    @Autowired GradoRepository gradoRepository;
    @Autowired SeccionRepository seccionRepository;
    @Autowired DataSeeder dataSeeder;
    @Autowired Validator validator;

    @Test
    void contextLoads() {
    }

    @Test
    void filtroAlumnosPorSituacionEnAnioEscolar() {
        AnioEscolar anio = anioRepository.findByAnio(LocalDate.now().getYear()).orElseThrow();
        Grado grado = gradoRepository.findAllByOrderByOrdenAsc().getFirst();
        Seccion seccion = seccionRepository.save(new Seccion(anio, grado, "F", Turno.MANANA, null, null, 10));

        Alumno sinMat = alumnoRepository.save(new Alumno("79990001", "Lucia", "FiltroTest",
                LocalDate.of(2015, 5, 10), "Apoderado 1", null, "apoderado1@correo.pe"));
        Alumno inscrito = alumnoRepository.save(new Alumno("79990002", "Mateo", "FiltroTest",
                LocalDate.of(2015, 6, 11), "Apoderado 2", null, "apoderado2@correo.pe"));
        Alumno matriculado = alumnoRepository.save(new Alumno("79990003", "Sofia", "FiltroTest",
                LocalDate.of(2015, 7, 12), "Apoderado 3", null, "apoderado3@correo.pe"));
        Alumno anulado = alumnoRepository.save(new Alumno("79990004", "Diego", "FiltroTest",
                LocalDate.of(2015, 8, 13), "Apoderado 4", null, "apoderado4@correo.pe"));

        // 1) Mateo: INSCRITA
        MatriculaResponse mInscrito = matriculaService.inscribir(
                new MatriculaRequest(inscrito.getId(), seccion.getId()), "test");

        // 2) Sofia: MATRICULADA (pagada)
        MatriculaResponse mMatriculado = matriculaService.inscribir(
                new MatriculaRequest(matriculado.getId(), seccion.getId()), "test");
        pagoService.pagarMatricula(mMatriculado.id(), null, "cajero");

        // 3) Diego: INSCRITA y luego ANULADA -> vuelve a ser SIN_MATRICULA con tuvoAnulacionEnAnio = true
        MatriculaResponse mAnulado = matriculaService.inscribir(
                new MatriculaRequest(anulado.getId(), seccion.getId()), "test");
        matriculaService.anular(mAnulado.id(), "test");

        // Filtrar SIN_MATRICULA con apellido FiltroTest
        List<AlumnoResponse> sinMatriculaList = alumnoService.buscar("FiltroTest", anio.getId(), SituacionAlumno.SIN_MATRICULA);
        assertEquals(2, sinMatriculaList.size());

        AlumnoResponse respLucia = sinMatriculaList.stream()
                .filter(a -> a.id().equals(sinMat.getId())).findFirst().orElseThrow();
        assertEquals(SituacionAlumno.SIN_MATRICULA, respLucia.situacion());
        assertNull(respLucia.seccionActual());
        assertFalse(respLucia.tuvoAnulacionEnAnio());

        AlumnoResponse respDiego = sinMatriculaList.stream()
                .filter(a -> a.id().equals(anulado.getId())).findFirst().orElseThrow();
        assertEquals(SituacionAlumno.SIN_MATRICULA, respDiego.situacion());
        assertNull(respDiego.seccionActual());
        assertTrue(respDiego.tuvoAnulacionEnAnio());

        // Filtrar INSCRITA con apellido FiltroTest
        List<AlumnoResponse> inscritosList = alumnoService.buscar("FiltroTest", anio.getId(), SituacionAlumno.INSCRITA);
        assertEquals(1, inscritosList.size());
        assertEquals(inscrito.getId(), inscritosList.getFirst().id());
        assertEquals(SituacionAlumno.INSCRITA, inscritosList.getFirst().situacion());
        assertEquals(mInscrito.id(), inscritosList.getFirst().matriculaActivaId());
        assertEquals(seccion.getDescripcion(), inscritosList.getFirst().seccionActual());

        // Filtrar MATRICULADA con apellido FiltroTest
        List<AlumnoResponse> matriculadosList = alumnoService.buscar("FiltroTest", anio.getId(), SituacionAlumno.MATRICULADA);
        assertEquals(1, matriculadosList.size());
        assertEquals(matriculado.getId(), matriculadosList.getFirst().id());
        assertEquals(SituacionAlumno.MATRICULADA, matriculadosList.getFirst().situacion());
        assertEquals(mMatriculado.id(), matriculadosList.getFirst().matriculaActivaId());
        assertEquals(seccion.getDescripcion(), matriculadosList.getFirst().seccionActual());
    }

    @Test
    void correoApoderado_registroEdicionDuplicadosYValidacion() {
        // 1) Registrar alumno normaliza correo (trim + minusculas)
        AlumnoResponse hermano1 = alumnoService.crear(new AlumnoRequest(
                "78880001", "Carlos", "Paredes", LocalDate.of(2016, 4, 10),
                "Juan Paredes", "987654321", "  Familia.Paredes@Correo.PE  "
        ), "admin");
        assertEquals("familia.paredes@correo.pe", hermano1.correoApoderado());

        // 2) Se permite repetir correo entre hermanos
        AlumnoResponse hermano2 = alumnoService.crear(new AlumnoRequest(
                "78880002", "Elena", "Paredes", LocalDate.of(2018, 9, 20),
                "Juan Paredes", "987654321", "familia.paredes@correo.pe"
        ), "admin");
        assertEquals("familia.paredes@correo.pe", hermano2.correoApoderado());

        // 3) Actualizar correo funciona correctamente
        AlumnoResponse actualizado = alumnoService.actualizar(hermano1.id(), new AlumnoRequest(
                "78880001", "Carlos", "Paredes", LocalDate.of(2016, 4, 10),
                "Juan Paredes", "987654321", "Nuevo.Correo@Gmail.COM"
        ));
        assertEquals("nuevo.correo@gmail.com", actualizado.correoApoderado());

        // 4) Validacion rechaza correo vacio o con formato invalido
        Set<ConstraintViolation<AlumnoRequest>> vacio = validator.validate(new AlumnoRequest(
                "78880003", "Luis", "Soto", LocalDate.of(2017, 1, 1),
                "Ana Soto", null, "   "
        ));
        assertFalse(vacio.isEmpty(), "El correo del apoderado debe ser obligatorio");

        Set<ConstraintViolation<AlumnoRequest>> invalido = validator.validate(new AlumnoRequest(
                "78880003", "Luis", "Soto", LocalDate.of(2017, 1, 1),
                "Ana Soto", null, "correo-sin-arroba"
        ));
        assertFalse(invalido.isEmpty(), "Debe rechazar correos con formato invalido");

        Set<ConstraintViolation<AlumnoRequest>> sinDominio = validator.validate(new AlumnoRequest(
                "78880003", "Luis", "Soto", LocalDate.of(2017, 1, 1),
                "Ana Soto", null, "usuario@dominio"
        ));
        assertFalse(sinDominio.isEmpty(), "Debe rechazar correos sin extension de dominio");
    }

    @Test
    void migracionCorreosAntiguos_rellenaRegistrosSinCorreo() {
        Alumno antiguo = new Alumno("78880099", "Pedro", "Antiguo",
                LocalDate.of(2015, 3, 15), "Rosa Antiguo", null, "temp@init.pe");
        antiguo = alumnoRepository.saveAndFlush(antiguo);
        antiguo.setCorreoApoderado("");
        alumnoRepository.saveAndFlush(antiguo);

        dataSeeder.migrarCorreosAntiguos();

        Alumno migrado = alumnoRepository.findById(antiguo.getId()).orElseThrow();
        assertEquals("apoderado.78880099@pendiente.edu", migrado.getCorreoApoderado());
    }
}
