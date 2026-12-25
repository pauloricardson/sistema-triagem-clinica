package com.clinica.triagem.sistema.exception.handler;

import com.clinica.triagem.sistema.exception.response.ExceptionResponse;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;

/**
 * Global handling os API exception, standardizing error response with {@link ExceptionResponse}
 */

@RestControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    private static final Logger log = LoggerFactory.getLogger(GlobalExceptionHandler.class);
    private static final HttpStatus HTTP_STATUS_500 = HttpStatus.INTERNAL_SERVER_ERROR;

    /**
     * Handles exception without a specific handler,
     * responding with status http 500
     */
    @ExceptionHandler(Exception.class)
    public final ResponseEntity<ExceptionResponse> handleAllException(Exception exception, WebRequest request) {

        log.error("Unexpected internal error in the request [{}]: ", request.getDescription(false), exception);

        return ResponseEntity
                .status(HTTP_STATUS_500)
                .body(ExceptionResponse.of(
                        HTTP_STATUS_500,
                        "Erro interno inesperado no servidor. Tente novamente mais tarde.",
                        request));

    }

}
