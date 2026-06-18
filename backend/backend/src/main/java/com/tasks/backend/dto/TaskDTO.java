package com.tasks.backend.dto;

import lombok.*;
import java.time.LocalDate;

@Data
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class TaskDTO {
    private Long id;
    private String titre;
    private String description;
    private LocalDate dateEcheance;
    private Boolean terminee;
    private Long userId;
    private String username;
}