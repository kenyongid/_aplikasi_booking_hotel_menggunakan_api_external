<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TravelPro - Jelajahi Dunia</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f4f7f6; color: #444; }
        
        /* NAVBAR */
        .navbar { background: white; box-shadow: 0 2px 15px rgba(0,0,0,0.05); padding: 15px 0; }
        .navbar-brand { font-weight: 700; color: #1abc9c !important; font-size: 1.5rem; }
        .nav-link { color: #555 !important; font-weight: 500; margin-left: 15px; transition: 0.3s; }
        .nav-link:hover, .nav-link.active { color: #1abc9c !important; }
        .btn-booking { background-color: #1abc9c; color: white; border-radius: 50px; padding: 8px 25px; font-weight: 600; transition: 0.3s; }
        .btn-booking:hover { background-color: #16a085; color: white; transform: translateY(-2px); }

        /* HERO SECTION */
        .hero-section {
            background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?w=1200');
            background-size: cover; background-position: center;
            height: 500px; display: flex; align-items: center; justify-content: center;
            text-align: center; color: white; border-radius: 0 0 50px 50px; margin-bottom: 50px;
        }
        .hero-title { font-size: 3.5rem; font-weight: 700; margin-bottom: 10px; text-shadow: 2px 2px 10px rgba(0,0,0,0.5); }
        .hero-subtitle { font-size: 1.2rem; font-weight: 300; margin-bottom: 30px; text-shadow: 1px 1px 5px rgba(0,0,0,0.5); }

        /* SECTION HEADERS */
        .section-title { font-weight: 700; color: #2c3e50; margin-bottom: 30px; position: relative; display: inline-block; }
        .section-title::after { content: ''; display: block; width: 50px; height: 3px; background: #1abc9c; margin-top: 10px; }

        /* NEWS CARDS */
        .news-card { border: none; border-radius: 15px; overflow: hidden; box-shadow: 0 5px 15px rgba(0,0,0,0.05); transition: 0.3s; height: 100%; background: white; }
        .news-card:hover { transform: translateY(-5px); box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .news-img { height: 200px; object-fit: cover; }
        .news-body { padding: 20px; }
        .news-title { font-weight: 700; font-size: 1.1rem; color: #2c3e50; margin-bottom: 10px; line-height: 1.4; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
        .news-desc { font-size: 0.85rem; color: #7f8c8d; line-height: 1.6; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden; margin-bottom: 15px; }
        .btn-read { color: #1abc9c; font-weight: 600; text-decoration: none; font-size: 0.9rem; }

        /* HOTEL RECOMMENDATION CARDS */
        .hotel-card { border: none; border-radius: 15px; overflow: hidden; position: relative; margin-bottom: 30px; cursor: pointer; transition: 0.3s; }
        .hotel-card:hover { transform: scale(1.02); }
        .hotel-img { height: 300px; object-fit: cover; width: 100%; filter: brightness(0.8); }
        .hotel-overlay { position: absolute; bottom: 0; left: 0; right: 0; padding: 20px; background: linear-gradient(to top, rgba(0,0,0,0.8), transparent); color: white; }
        .hotel-name { font-size: 1.5rem; font-weight: 700; }
        .hotel-loc { font-size: 0.9rem; opacity: 0.9; }
        .hotel-price { position: absolute; top: 20px; right: 20px; background: #1abc9c; color: white; padding: 5px 15px; border-radius: 20px; font-weight: 700; }

        /* TRANSACTION / BOOKING STYLE */
        .transaction-wrapper { background: white; padding: 40px; border-radius: 20px; box-shadow: 0 5px 30px rgba(0,0,0,0.05); }
        .form-control { border-radius: 10px; padding: 12px; border: 1px solid #eee; background-color: #f9f9f9; }
        .form-control:focus { background-color: white; border-color: #1abc9c; box-shadow: none; }
        
        .hidden { display: none !important; }
    </style>
</head>
<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="#"><i class="fas fa-plane-departure me-2"></i>TravelPro</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav mx-auto">
                    <li class="nav-item"><a class="nav-link active" href="#" id="nav-home">Beranda</a></li>
                    <li class="nav-item"><a class="nav-link" href="#news-section">Berita Travel</a></li>
                    <li class="nav-item"><a class="nav-link" href="#recommendation-section">Rekomendasi</a></li>
                </ul>
                <div class="d-flex align-items-center">
                    <div class="me-3 text-end d-none d-lg-block">
                        <small class="d-block text-muted" style="font-size: 0.7rem;">Halo, <span id="nav-user">User</span></small>
                        <span class="badge bg-secondary text-uppercase" id="nav-role" style="font-size: 0.6rem;">Role</span>
                    </div>
                    <button class="btn btn-booking me-2" id="nav-transaction"><i class="fas fa-list-alt me-1"></i> Pesanan Saya</button>
                    <button class="btn btn-outline-danger btn-sm rounded-circle" id="logout-button" title="Logout"><i class="fas fa-power-off"></i></button>
                </div>
            </div>
        </div>
    </nav>

    <!-- HALAMAN UTAMA (PORTAL) -->
    <div id="portal-view">
        
        <!-- HERO SECTION -->
        <div class="hero-section">
            <div class="container">
                <h1 class="hero-title">Temukan Pengalaman Baru</h1>
                <p class="hero-subtitle">Jelajahi destinasi impian dan hotel terbaik di seluruh dunia dengan harga terbaik.</p>
                <button class="btn btn-light btn-lg rounded-pill px-5 fw-bold text-success" onclick="document.getElementById('nav-transaction').click()">Booking Sekarang</button>
            </div>
        </div>

        <div class="container">
            
            <!-- NEWS SECTION (API EXTERNAL) -->
            <section id="news-section" class="mb-5">
                <h2 class="section-title">Berita Travel Terkini</h2>
                <div class="row g-4" id="news-container">
                    <!-- Loading Spinner -->
                    <div class="col-12 text-center py-5">
                        <div class="spinner-border text-success" role="status"></div>
                        <p class="mt-2 text-muted">Sedang mengambil berita dari seluruh dunia...</p>
                    </div>
                </div>
            </section>

            <!-- HOTEL RECOMMENDATION (STATIC TAPI KEREN) -->
            <section id="recommendation-section" class="mb-5">
                <h2 class="section-title">Rekomendasi Hotel Pilihan</h2>
                <div class="row">
                    <div class="col-md-4">
                        <div class="hotel-card" onclick="autoFillBooking('The Mulia Resort', 'Bali')">
                            <span class="hotel-price">$250/malam</span>
                            <img src="https://images.unsplash.com/photo-1571896349842-6e547adc9a3e?w=600" class="hotel-img">
                            <div class="hotel-overlay">
                                <div class="hotel-name">The Mulia Resort</div>
                                <div class="hotel-loc"><i class="fas fa-map-marker-alt me-1"></i> Nusa Dua, Bali</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="hotel-card" onclick="autoFillBooking('Marina Bay Sands', 'Singapore')">
                            <span class="hotel-price">$450/malam</span>
                            <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600" class="hotel-img">
                            <div class="hotel-overlay">
                                <div class="hotel-name">Marina Bay Sands</div>
                                <div class="hotel-loc"><i class="fas fa-map-marker-alt me-1"></i> Singapore</div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="hotel-card" onclick="autoFillBooking('Ritz Paris', 'Paris')">
                            <span class="hotel-price">$800/malam</span>
                            <img src="https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?w=600" class="hotel-img">
                            <div class="hotel-overlay">
                                <div class="hotel-name">Ritz Paris</div>
                                <div class="hotel-loc"><i class="fas fa-map-marker-alt me-1"></i> Paris, France</div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

        </div>
    </div>

    <!-- HALAMAN TRANSAKSI (CRUD) - TERSEMBUNYI -->
    <div id="transaction-view" class="hidden container mt-5">
        <div class="transaction-wrapper">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h3 class="fw-bold text-dark"><i class="fas fa-suitcase me-2"></i> Manajemen Pesanan</h3>
                <button class="btn btn-outline-secondary rounded-pill px-4" onclick="showPortal()"><i class="fas fa-arrow-left me-2"></i>Kembali ke Beranda</button>
            </div>

            <!-- FORM & TABLE LAYOUT -->
            <div class="row g-5">
                <!-- FORM -->
                <div class="col-lg-4">
                    <div class="p-4 bg-light rounded-4">
                        <h5 class="mb-4 fw-bold" id="formTitle">Buat Pesanan Baru</h5>
                        <form id="bookingForm">
                            <input type="hidden" id="editId">
                            <div class="mb-3">
                                <label class="small text-muted mb-1">Nama Pemesan</label>
                                <input type="text" id="customer" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="small text-muted mb-1">Pilih Hotel</label>
                                <input type="text" id="hotel" class="form-control" placeholder="Contoh: Hotel Bali..." required>
                            </div>
                            <div class="mb-3">
                                <label class="small text-muted mb-1">Tanggal Check-in</label>
                                <input type="date" id="date" class="form-control" required>
                            </div>
                            <div class="mb-4">
                                <label class="small text-muted mb-1">Durasi (Malam)</label>
                                <input type="number" id="nights" class="form-control" min="1" value="1" required>
                            </div>
                            <button type="submit" class="btn btn-booking w-100 py-2" id="btnSubmit">Konfirmasi Pesanan</button>
                            <button type="button" onclick="resetForm()" class="btn btn-outline-secondary w-100 mt-2" id="btnCancel" style="display:none;">Batal Edit</button>
                        </form>
                    </div>
                </div>

                <!-- TABLE -->
                <div class="col-lg-8">
                    <h5 class="mb-4 fw-bold">Riwayat Pesanan</h5>
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Customer</th>
                                    <th>Hotel</th>
                                    <th>Tanggal</th>
                                    <th>Durasi</th>
                                    <th id="th-aksi" class="text-end"></th>
                                </tr>
                            </thead>
                            <tbody id="bookingsBody">
                                <!-- Data di-load JS -->
                            </tbody>
                        </table>
                    </div>
                    <div id="empty-state" class="text-center py-5 hidden">
                        <img src="https://cdn-icons-png.flaticon.com/512/4076/4076432.png" width="80" class="mb-3 opacity-50">
                        <p class="text-muted">Belum ada data pesanan.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="bg-white py-4 mt-5 border-top">
        <div class="container text-center">
            <small class="text-muted">&copy; 2025 TravelPro. Built with REST API & Token Auth.</small>
        </div>
    </footer>

    <!-- JAVASCRIPT LOGIC -->
    <script>
        // --- 1. SETUP & AUTH ---
        const token = localStorage.getItem('api_token');
        const userRole = localStorage.getItem('user_role');
        const username = localStorage.getItem('username');

        // Proteksi Halaman
        if(!token) window.location.href = 'index.php';

        // Tampilkan Info User
        document.getElementById('nav-user').innerText = username;
        document.getElementById('nav-role').innerText = userRole;

        // Tambah Header Tabel jika Admin
        if(userRole === 'admin') {
            document.getElementById('th-aksi').innerText = 'Aksi';
        }

        const API_BASE = '../api';
        const Toast = Swal.mixin({ toast: true, position: 'top-end', showConfirmButton: false, timer: 3000 });

        // --- 2. FUNGSI FETCH UTAMA (AUTO TOKEN) ---
        async function api(endpoint, method = 'GET', body = null) {
            const opts = {
                method,
                headers: {
                    'Content-Type': 'application/json',
                    'Authorization': `Bearer ${token}` // Token dikirim di sini
                }
            };
            if(body) opts.body = JSON.stringify(body);

            try {
                const res = await fetch(`${API_BASE}${endpoint}`, opts);
                if(res.status === 401) {
                    localStorage.clear();
                    window.location.href = 'index.php';
                    return null;
                }
                return await res.json();
            } catch(e) {
                return { status: 'error', message: 'Koneksi gagal' };
            }
        }

        // --- 3. LOGIKA PAGE SWITCHING ---
        const portalView = document.getElementById('portal-view');
        const transView = document.getElementById('transaction-view');
        const navHome = document.getElementById('nav-home');

        function showPortal() {
            portalView.classList.remove('hidden');
            transView.classList.add('hidden');
            navHome.classList.add('active');
            window.scrollTo(0, 0);
        }

        function showTransaction() {
            portalView.classList.add('hidden');
            transView.classList.remove('hidden');
            navHome.classList.remove('active');
            loadBookings(); // Load data saat buka menu transaksi
            window.scrollTo(0, 0);
        }

        // Event Listeners Navigasi
        document.getElementById('nav-home').onclick = (e) => { e.preventDefault(); showPortal(); };
        document.getElementById('nav-transaction').onclick = () => showTransaction();
        
        // Logout
        document.getElementById('logout-button').onclick = async () => {
            await api('/logout');
            localStorage.clear();
            window.location.href = 'index.php';
        };

        // --- 4. LOAD NEWS (BERITA) ---
        async function loadNews() {
            const container = document.getElementById('news-container');
            const res = await api('/news');

            if(res && res.articles) {
                container.innerHTML = '';
                // Tampilkan 3 berita saja biar rapi
                res.articles.slice(0, 3).forEach(item => {
                    if(!item.urlToImage) return;
                    container.innerHTML += `
                    <div class="col-md-4">
                        <div class="news-card">
                            <img src="${item.urlToImage}" class="news-img w-100">
                            <div class="news-body">
                                <div class="news-title"><a href="${item.url}" target="_blank" class="text-decoration-none text-dark">${item.title}</a></div>
                                <div class="news-desc">${item.description || ''}</div>
                                <a href="${item.url}" target="_blank" class="btn-read">BACA SELENGKAPNYA <i class="fas fa-arrow-right ms-1"></i></a>
                            </div>
                        </div>
                    </div>`;
                });
            } else {
                container.innerHTML = '<div class="col-12 text-center text-muted">Gagal memuat berita (API Limit).</div>';
            }
        }

        // --- 5. CRUD TRANSAKSI ---
        async function loadBookings() {
            const tbody = document.getElementById('bookingsBody');
            tbody.innerHTML = '<tr><td colspan="5" class="text-center py-4">Memuat data...</td></tr>';
            
            const res = await api('/bookings');
            
            tbody.innerHTML = '';
            if(!res || !res.data || res.data.length === 0) {
                document.getElementById('empty-state').classList.remove('hidden');
                return;
            } else {
                document.getElementById('empty-state').classList.add('hidden');
            }

            res.data.forEach(item => {
                let btns = '';
                if(userRole === 'admin') {
                    btns = `<td class="text-end">
                        <button class="btn btn-sm btn-outline-warning me-1" onclick="editData(${item.id}, '${item.customer}', '${item.hotel}', '${item.date}', ${item.nights})"><i class="fas fa-edit"></i></button>
                        <button class="btn btn-sm btn-outline-danger" onclick="deleteData(${item.id})"><i class="fas fa-trash"></i></button>
                    </td>`;
                }
                tbody.innerHTML += `
                <tr>
                    <td class="fw-bold">${item.customer}</td>
                    <td>${item.hotel}</td>
                    <td>${item.date}</td>
                    <td><span class="badge bg-light text-dark border">${item.nights} Malam</span></td>
                    ${btns}
                </tr>`;
            });
        }

        // Submit Form
        document.getElementById('bookingForm').onsubmit = async (e) => {
            e.preventDefault();
            const id = document.getElementById('editId').value;
            const data = {
                customer: document.getElementById('customer').value,
                hotel: document.getElementById('hotel').value,
                date: document.getElementById('date').value,
                nights: document.getElementById('nights').value
            };

            const endpoint = id ? `/bookings/${id}` : '/bookings';
            const method = id ? 'PUT' : 'POST';

            const res = await api(endpoint, method, data);
            if(res.status === 'success') {
                Toast.fire({ icon: 'success', title: res.message });
                resetForm();
                loadBookings();
            } else {
                Swal.fire('Error', res.message, 'error');
            }
        };

        // Actions
        window.deleteData = async (id) => {
            const c = await Swal.fire({ title: 'Hapus Pesanan?', icon: 'warning', showCancelButton: true, confirmButtonText: 'Ya', cancelButtonText: 'Batal' });
            if(c.isConfirmed) {
                const res = await api(`/bookings/${id}`, 'DELETE');
                if(res.status === 'success') {
                    Toast.fire({ icon: 'success', title: 'Terhapus' });
                    loadBookings();
                } else {
                    Swal.fire('Gagal', res.message, 'error');
                }
            }
        };

        window.editData = (id, c, h, d, n) => {
            document.getElementById('editId').value = id;
            document.getElementById('customer').value = c;
            document.getElementById('hotel').value = h;
            document.getElementById('date').value = d;
            document.getElementById('nights').value = n;
            document.getElementById('formTitle').innerText = 'Edit Pesanan';
            document.getElementById('btnSubmit').innerText = 'Update Perubahan';
            document.getElementById('btnCancel').style.display = 'block';
        };

        window.resetForm = () => {
            document.getElementById('bookingForm').reset();
            document.getElementById('editId').value = '';
            document.getElementById('formTitle').innerText = 'Buat Pesanan Baru';
            document.getElementById('btnSubmit').innerText = 'Konfirmasi Pesanan';
            document.getElementById('btnCancel').style.display = 'none';
        };

        // Fitur Tambahan: Auto Fill dari Rekomendasi
        window.autoFillBooking = (hotelName, location) => {
            showTransaction();
            document.getElementById('hotel').value = hotelName;
            // Scroll ke form
            document.querySelector('.transaction-wrapper').scrollIntoView({ behavior: 'smooth' });
            Toast.fire({ icon: 'info', title: `Hotel ${hotelName} dipilih!` });
        };

        // Init
        loadNews();
    </script>
</body>
</html>