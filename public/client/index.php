<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - HotelBooking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        /* --- 1. CSS BODY (Parent) --- */
        body {
            font-family: 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            margin: 0; 
            padding: 0;
            min-height: 100vh; /* Tinggi minimal seukuran layar penuh */
            display: flex;     /* Aktifkan Flexbox */
            align-items: center;     /* Tengahkan Vertikal (Atas-Bawah) */
            justify-content: center; /* Tengahkan Horizontal (Kiri-Kanan) */
            background: linear-gradient(135deg, #1abc9c, #16a085);
        }

        /* --- 2. CSS CARD (Child) --- */
        .card {
            border: none; 
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden; 
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(5px);
            
            /* Agar responsif: */
            width: 100%;       /* Lebar dasar 100% */
            max-width: 400px;  /* Tapi jangan lebih lebar dari 400px */
            margin: 20px;      /* Jarak aman di HP agar tidak nempel pinggir */
        }

        .card-title { color: #2c3e50; font-weight: 700; font-size: 2.2em; margin-bottom: 1.5rem; }
        .form-control { border-radius: 8px; padding: 12px 15px; transition: all 0.3s ease; }
        .form-control:focus { border-color: #1abc9c; box-shadow: 0 0 0 0.25rem rgba(26, 188, 156, 0.25); }
        
        .btn-primary {
            border-radius: 8px; padding: 12px 15px; font-weight: 600;
            background-color: #1abc9c; border-color: #1abc9c; transition: all 0.3s ease;
        }
        .btn-primary:hover { background-color: #16a085; border-color: #16a085; transform: translateY(-2px); }
        .auth-toggle a { color: #1abc9c; text-decoration: none; font-weight: 600; }
        .auth-toggle a:hover { color: #16a085; text-decoration: underline; }
    </style>
</head>
<body>

   
    <div class="card text-center p-4">
        <div class="card-body">
            <h2 class="card-title mb-4">Welcome Back!</h2>
            <form id="loginForm">
                <div class="mb-3">
                    <input type="text" id="login-user" class="form-control form-control-lg" placeholder="Username" required>
                </div>
                <div class="mb-4">
                    <input type="password" id="login-pass" class="form-control form-control-lg" placeholder="Password" required>
                </div>
                <div class="d-grid gap-2">
                    <button type="submit" class="btn btn-primary btn-lg">Login</button>
                </div>
            </form>
            <div class="text-center mt-4 auth-toggle">
                Belum punya akun? <a href="register.php">Daftar sekarang</a>
            </div>
        </div>
    </div>

    <script>
        // --- 1. CEK TOKEN DI LOCAL STORAGE ---
        if (localStorage.getItem('api_token')) {
            window.location.href = 'dashboard.php';
        }

        const loginApiUrl = 'http://127.0.0.1:8000/api/login';
        const Toast = Swal.mixin({ toast: true, position: 'top-end', showConfirmButton: false, timer: 3000 });

        document.getElementById('loginForm').addEventListener('submit', async (e) => {
            e.preventDefault();
            const data = {
                username: document.getElementById('login-user').value,
                password: document.getElementById('login-pass').value
            };
            try {
                const response = await fetch(loginApiUrl, {
                    method: 'POST', 
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify(data)
                });
                const result = await response.json();
                
                if (result.status !== 'success') throw new Error(result.message);
                
                // --- 2. SIMPAN TOKEN KE BROWSER ---
                localStorage.setItem('api_token', result.token);
                localStorage.setItem('user_role', result.role);
                localStorage.setItem('username', result.username);

                Toast.fire({ icon: 'success', title: result.message });
                setTimeout(() => { window.location.href = 'dashboard.php'; }, 1000);
                
            } catch (error) {
                Swal.fire('Error', error.message, 'error');
            }
        });
    </script>
</body>
</html>