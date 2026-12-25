package com.clinica.triagem.sistema.exception.response;

import org.springframework.http.HttpStatus;
import org.springframework.web.context.request.WebRequest;

import java.time.Instant;

/**
 * Standard API error response body.
 *
 * @param timestamp time when the error occurred
 * @param status HTTP status code (e.g., 400, 404, 500)
 * @param error standard HTTP status description (e.g., "Not Found", "Internal Server Error")
 * @param message message describing the error
 * @param path request URI where the error occurred
 */

public record ExceptionResponse(
        Instant timestamp,
        int status,
        String error,
        String message,
        String path
) {
    public static ExceptionResponse of(HttpStatus status, String message, WebRequest request) {
        return new ExceptionResponse(
                Instant.now(),
                status.value(),
                status.getReasonPhrase(),
                message,
                request.getDescription(false).replace("uri", "")
        );
    }
}
