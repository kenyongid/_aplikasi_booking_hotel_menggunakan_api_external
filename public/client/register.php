<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registrasi - HotelBooking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0; padding: 0;
            min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            background: linear-gradient(135deg, #1abc9c, #16a085);
        }
        .card {
            border: none; border-radius: 15px; width: 400px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(5px);
        }
        .btn-primary { background-color: #1abc9c; border-color: #1abc9c; font-weight: 600; }
        .btn-primary:hover { background-color: #16a085; border-color: #16a085; }
        a { text-decoration: none; color: #1abc9c; font-weight: 600; }
    </style>
</head>
<body>

    <div class="card p-4 text-center">
        <h2 class="mb-4 fw-bold" style="color:#2c3e50;">Join Us!</h2>
        
        <form id="registerForm">
            <div class="mb-3">
                <input type="text" id="reg-user" class="form-control form-control-lg" placeholder="Username" required>
            </div>
            <div class="mb-3">
                <input type="email" id="reg-email" class="form-control form-control-lg" placeholder="Email" required>
            </div>
            <div class="mb-4">
                <input type="password" id="reg-pass" class="form-control form-control-lg" placeholder="Password" required>
            </div>
            <button type="submit" class="btn btn-primary btn-lg w-100">Daftar</button>
        </form>

        <div class="mt-4">
            Sudah punya akun? <a href="index.php">Login di sini</a>
        </div>
    </div>

    <script>
        // --- CEK TOKEN ---
        // Kalau sudah login, lempar ke dashboard
        if (localStorage.getItem('api_token')) {
            window.location.href = 'dashboard.php';
        }

        // --- URL API LARAVEL ---
        // Pastikan port-nya benar (biasanya 8000)
        const registerApiUrl = 'http://127.0.0.1:8000/api/register';
        
        document.getElementById('registerForm').addEventListener('submit', async (e) => {
            e.preventDefault();
            
            // Ambil data dari form
            const data = {
                username: document.getElementById('reg-user').value,
                email: document.getElementById('reg-email').value,
                password: document.getElementById('reg-pass').value
            };

            // Debugging (Cek di Console F12 kalau error)
            console.log("Mengirim data ke:", registerApiUrl);
            console.log("Data:", data);

            try {
                const response = await fetch(registerApiUrl, {
                    method: 'POST', 
                    headers: { 
                        'Content-Type': 'application/json',
                        'Accept': 'application/json' // PENTING BUAT LARAVEL
                    },
                    body: JSON.stringify(data)
                });

                // Cek respon mentah dulu (buat debugging error HTML)
                const rawText = await response.text();
                console.log("Respon Server:", rawText);

                let result;
                try {
                    result = JSON.parse(rawText); // Ubah ke JSON
                } catch (e) {
                    // Kalau gagal parse JSON, berarti server kirim HTML Error
                    throw new Error("Server Error (Bukan JSON). Cek Console.");
                }

                // Cek status dari API Laravel
                if (!response.ok) {
                    throw new Error(result.message || 'Gagal register');
                }
                
                // --- SUKSES ---
                await Swal.fire({
                    icon: 'success',
                    title: 'Berhasil!',
                    text: result.message,
                    timer: 2000,
                    showConfirmButton: false
                });
                
                window.location.href = 'index.php'; // Pindah ke login

            } catch (error) {
                console.error(error);
                Swal.fire('Gagal', error.message, 'error');
            }
        });
    </script>
</body>
</html>