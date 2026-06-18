package com.tasks.backend.service;

import com.tasks.backend.dto.TaskDTO;
import com.tasks.backend.model.Task;
import com.tasks.backend.model.User;
import com.tasks.backend.repository.TaskRepository;
import com.tasks.backend.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class TaskService {

    private final TaskRepository taskRepository;
    private final UserRepository userRepository;

    public TaskDTO createTask(TaskDTO dto) {
        User user = userRepository.findById(dto.getUserId())
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));

        Task task = Task.builder()
                .titre(dto.getTitre())
                .description(dto.getDescription())
                .dateEcheance(dto.getDateEcheance())
                .terminee(false)
                .user(user)
                .build();

        return toDTO(taskRepository.save(task));
    }

    public List<TaskDTO> getTasksByUser(Long userId) {
        return taskRepository.findByUserId(userId)
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    public List<TaskDTO> getAllTasks() {
        return taskRepository.findAll()
                .stream().map(this::toDTO).collect(Collectors.toList());
    }

    public TaskDTO updateTask(Long id, TaskDTO dto) {
        Task task = taskRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Tâche non trouvée"));

        task.setTitre(dto.getTitre());
        task.setDescription(dto.getDescription());
        task.setDateEcheance(dto.getDateEcheance());
        task.setTerminee(dto.getTerminee());

        return toDTO(taskRepository.save(task));
    }

    public void deleteTask(Long id) {
        taskRepository.deleteById(id);
    }

    public TaskDTO toggleTerminee(Long id) {
        Task task = taskRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Tâche non trouvée"));
        task.setTerminee(!task.getTerminee());
        return toDTO(taskRepository.save(task));
    }

    private TaskDTO toDTO(Task task) {
        return TaskDTO.builder()
                .id(task.getId())
                .titre(task.getTitre())
                .description(task.getDescription())
                .dateEcheance(task.getDateEcheance())
                .terminee(task.getTerminee())
                .userId(task.getUser().getId())
                .username(task.getUser().getUsername())
                .build();
    }
}