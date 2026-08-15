package com.example.taskapi;

import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api")
@CrossOrigin
public class TaskController {
    private final TaskRepository repository;

    public TaskController(TaskRepository repository) {
        this.repository = repository;
    }

    @GetMapping("/health")
    public String health() {
        return "OK";
    }

    @GetMapping("/tasks")
    public List<Task> getTasks() {
        return repository.findAll();
    }

    @PostMapping("/tasks")
    public Task create(@RequestBody Task task) {
        return repository.save(new Task(task.getTitle()));
    }
}
