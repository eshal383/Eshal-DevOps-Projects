import { useEffect, useState } from "react";

const BACKEND_URL = process.env.REACT_APP_BACKEND_URL;

function App() {
  const [tasks, setTasks] = useState([]);
  const [status, setStatus] = useState("connecting");
  const [task, setTask] = useState("");

  useEffect(() => {
    fetch(`${BACKEND_URL}/tasks`)
      .then(r => r.json())
      .then(data => {
        setTasks(data);
        setStatus("connected");
      })
      .catch(() => setStatus("disconnected"));
  }, []);

  const addTask = () => {
    fetch(`${BACKEND_URL}/tasks`, {
      method: "POST",
      headers: {"Content-Type":"application/json"},
      body: JSON.stringify({task})
    }).then(() => window.location.reload());
  };

  return (
    <div>
      <h2>TaskPulse Lite</h2>

      {status === "disconnected" && <p style={{color:"red"}}>❌ Backend Not Reachable</p>}

      <input onChange={e => setTask(e.target.value)} />
      <button onClick={addTask}>Add</button>

      <ul>
        {tasks.map((t,i)=> <li key={i}>{t}</li>)}
      </ul>
    </div>
  );
}

export default App;
