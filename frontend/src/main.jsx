import React, {useEffect, useState} from "react";
import {createRoot} from "react-dom/client";
import "./style.css";

const API = "/api";

function App() {
  const [tasks, setTasks] = useState([]);
  const [title, setTitle] = useState("");

  const load = () => fetch(`${API}/tasks`).then(r => r.json()).then(setTasks);

  useEffect(() => { load(); }, []);

  const add = async () => {
    if (!title.trim()) return;
    await fetch(`${API}/tasks`, {
      method: "POST",
      headers: {"Content-Type": "application/json"},
      body: JSON.stringify({title})
    });
    setTitle("");
    load();
  };

  return <main>
    <h1>Full-Stack Task App</h1>
    <p>React → Nginx → Spring Boot → PostgreSQL</p>
    <div>
      <input value={title} onChange={e => setTitle(e.target.value)} placeholder="New task"/>
      <button onClick={add}>Add</button>
    </div>
    <ul>{tasks.map(t => <li key={t.id}>{t.title}</li>)}</ul>
  </main>;
}

createRoot(document.getElementById("root")).render(<App />);
