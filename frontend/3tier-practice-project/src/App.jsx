import { useEffect, useState } from 'react';
import axios from 'axios';

function App() {
	const [form, setForm] = useState({ name: '', email: '' });
	const [users, setUsers] = useState([]);

	const API = 'http://localhost:5000';

	const handleChange = (e) => {
		setForm({ ...form, [e.target.name]: e.target.value });
	};

	const fetchUsers = async () => {
		const res = await axios.get(`${API}/users`);
		setUsers(res.data);
	};

	const handleSubmit = async (e) => {
		e.preventDefault();
		await axios.post(`${API}/users`, form);
		setForm({ name: '', email: '' });
		fetchUsers();
	};

	useEffect(() => {
		fetchUsers();
	}, []);

	return (
		<div style={styles.page}>
			<div style={styles.card}>
				<h2 style={styles.heading}>✨ User Registration</h2>

				<form onSubmit={handleSubmit} style={styles.form}>
					<input
						type='text'
						name='name'
						placeholder='Enter Name'
						value={form.name}
						onChange={handleChange}
						required
						style={styles.input}
					/>

					<input
						type='email'
						name='email'
						placeholder='Enter Email'
						value={form.email}
						onChange={handleChange}
						required
						style={styles.input}
					/>

					<button type='submit' style={styles.button}>
						Add User
					</button>
				</form>

				<h3 style={styles.subHeading}>📋 User List</h3>

				<div style={styles.userContainer}>
					{users.map((user) => (
						<div key={user.id} style={styles.userCard}>
							<strong>{user.name}</strong>
							<span>{user.email}</span>
						</div>
					))}
				</div>
			</div>
		</div>
	);
}

const styles = {
	page: {
		minHeight: '100vh',
		width: '100%',
		display: 'flex',
		justifyContent: 'center',
		alignItems: 'center',
		background: 'linear-gradient(135deg, #667eea, #764ba2)',
	},
	card: {
		background: '#fff',
		padding: '40px',
		borderRadius: '20px',
		width: '100%',
		maxWidth: '700px',
		boxShadow: '0 20px 50px rgba(0,0,0,0.2)',
	},
	heading: {
		marginBottom: '25px',
		fontSize: '28px',
	},
	subHeading: {
		marginTop: '30px',
		fontSize: '20px',
	},
	form: {
		display: 'flex',
		flexDirection: 'column',
		gap: '18px',
	},
	input: {
		padding: '14px',
		borderRadius: '10px',
		border: '1px solid #ddd',
		fontSize: '16px',
	},
	button: {
		padding: '14px',
		borderRadius: '10px',
		border: 'none',
		background: 'linear-gradient(135deg, #667eea, #764ba2)',
		color: '#fff',
		fontSize: '16px',
		fontWeight: 'bold',
		cursor: 'pointer',
	},
	userContainer: {
		marginTop: '20px',
		display: 'grid',
		gridTemplateColumns: 'repeat(auto-fill, minmax(250px, 1fr))',
		gap: '15px',
	},
	userCard: {
		padding: '15px',
		background: '#f4f6ff',
		borderRadius: '10px',
		boxShadow: '0 5px 15px rgba(0,0,0,0.05)',
	},
};

export default App;
