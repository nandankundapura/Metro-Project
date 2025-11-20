<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page isELIgnored="false" %>

<html lang="en">
<head>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
          crossorigin="anonymous">
    <title>Add Price</title>
    <link rel="icon" href="https://www.x-workz.in/Logo.png">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

    <!-- Select2 -->
    <link href="https://cdn.jsdelivr.net/npm/select2@4.0.13/dist/css/select2.min.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/select2@4.0.13/dist/js/select2.min.js"></script>

    <!-- Material Icons + Font -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --neon: #38bdf8;
            --glass-bg: rgba(255,255,255,0.06);
            --glass-border: rgba(255,255,255,0.08);
            --card-shadow: 0 6px 30px rgba(2,6,23,0.6);
        }

        html,body { height:100%; margin:0; }
        body {
            background: radial-gradient(circle at top left, #0a0f1e, #0f1a33);
            color: #e2e8f0;
            font-family: 'Poppins', system-ui, -apple-system, "Segoe UI", Roboto, Arial;
            min-height:100vh;
            -webkit-font-smoothing:antialiased;
            -moz-osx-font-smoothing:grayscale;
        }

        /* Header */
        header {
            background: rgba(15,23,42,0.85);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255,255,255,0.06);
            padding: 0.6rem 1rem;
        }
        header .top-row { display:flex; align-items:center; justify-content:space-between; gap:1rem; }
        header img { max-height:50px; }

        nav { display:flex; gap:.6rem; align-items:center; }
        nav a {
            color: #e2e8f0 !important;
            font-weight:500;
            margin: 0 6px;
            position: relative;
            transition: all .25s ease;
            padding: .35rem .6rem;
            border-radius: 8px;
            text-decoration: none;
        }
        nav a::after {
            content: '';
            position: absolute;
            left: 8px;
            bottom: -8px;
            height: 2px;
            width: 0;
            background: var(--neon);
            box-shadow: 0 0 8px var(--neon);
            transition: width .28s ease;
        }
        nav a:hover {
            color: var(--neon) !important;
            transform: translateY(-3px);
            background: rgba(56,189,248,0.03);
        }
        nav a:hover::after { width: calc(100% - 16px); }

        .profile-img {
            width:72px;
            height:72px;
            object-fit:cover;
            border-radius:50%;
            border:2px solid rgba(56,189,248,0.18);
            box-shadow: 0 4px 20px rgba(56,189,248,0.06);
            cursor:pointer;
        }

        .dropdown .btn-secondary {

            background: rgba(255,255,255,0.04);
            color: #e2e8f0;
            border: 1px solid rgba(255,255,255,0.06);
        }

        .dropdown-menu { background:#1e293b; border:1px solid rgba(255,255,255,0.06); }
        .dropdown-menu a { color: #e2e8f0 !important; }

        /* Page container */
        .page-wrap { max-width: 900px; margin: 28px auto; padding: 0 16px; }

        /* Metro card */
        .metro-card {
            background: var(--glass-bg);
            border-radius: 14px;
            border: 1px solid var(--glass-border);
            box-shadow: var(--card-shadow);
            padding: 18px;
            backdrop-filter: blur(10px);
            overflow: hidden;
            animation: fadeSlideIn .7s ease forwards;
            color: #e2e8f0;
        }
        @keyframes fadeSlideIn { from { opacity:0; transform:translateY(22px);} to { opacity:1; transform:translateY(0);} }

        /* Train-line (neon) */
        .train-line {
            position: relative;
            height: 4px;
            width: 100%;
            background: linear-gradient(90deg, transparent, var(--neon), transparent);
            border-radius: 3px;
            box-shadow: 0 0 12px rgba(56,189,248,0.16);
            margin-bottom: 12px;
            overflow: hidden;
        }
        .train {
            position: absolute;
            top: -9px;
            width: 28px;
            height: 16px;
            background: var(--neon);
            border-radius: 3px;
            box-shadow: 0 0 15px var(--neon), inset 0 0 20px rgba(59,130,246,0.25);
            animation: moveTrain 3.2s linear infinite;
        }
        @keyframes moveTrain {
            0% { left: -32px; opacity: 0; }
            5% { opacity: 1; }
            95% { opacity: 1; }
            100% { left: 102%; opacity: 0; }
        }

        /* Title */
        .page-title {
            color: #93c5fd;
            letter-spacing: 1px;
            margin: 6px 0 14px;
            font-weight: 700;
            text-transform: uppercase;
            display:flex;
            align-items:center;
            gap:.6rem;
            font-size: .95rem;
        }
        .page-title .material-icons { color: var(--neon); font-size: 26px; }

        /* Inputs / selects (glass look) */
        .form-control {
            background-color: rgba(255,255,255,0.06) !important;
            border: 1px solid rgba(255,255,255,0.08) !important;
            color: #e2e8f0 !important;
            border-radius: 8px;
            padding: .5rem .65rem;
            transition: box-shadow .18s ease, border-color .18s ease;
        }
        .form-control::placeholder { color: rgba(226,232,240,0.45); }
        .form-control:focus {
            border-color: var(--neon) !important;
            box-shadow: 0 0 10px rgba(56,189,248,0.18) !important;
            background-color: rgba(255,255,255,0.03) !important;
            color: #fff !important;
            outline: none;
        }

        /* select2 adjustments to match glass */
        .select2-container .select2-selection--single {
            background: rgba(255,255,255,0.06) !important;
            border: 1px solid rgba(255,255,255,0.08) !important;
            color: #e2e8f0;
            border-radius: 8px !important;
            height: auto !important;
            padding: .35rem .6rem;
        }
        .select2-container--default .select2-selection--single .select2-selection__arrow b {
            border-color: #e2e8f0 !important;
        }
        .select2-container--default .select2-results__option--highlighted[aria-selected] {
            background-color: black;
            color: #fff;
        }

        label.form-label { color: #cbd5e1; font-weight: 500; }

        /* Metro button */
        .btn-metro {
            background: linear-gradient(90deg,#3b82f6,#06b6d4);
            border: none;
            color: white;
            font-weight: 600;
            border-radius: 8px;
            padding: .45rem .9rem;
            transition: all .22s ease;
            box-shadow: 0 6px 18px rgba(3,105,161,0.08);
        }
        .btn-metro:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(6,182,212,0.12);
        }

        /* keep card body transparent to preserve metro look */
        .card { background: transparent; border: none; }
        .card-body { padding: 0; color: #e2e8f0; }

        /* footer */
        footer.app-footer {
            background: rgba(15,23,42,0.9);
            color: #94a3b8;
            border-top: 1px solid rgba(255,255,255,0.04);
            padding: .9rem 1rem;
        }

        @media (max-width:860px) {
            .profile-img { width:56px; height:56px; }
            nav { gap:.4rem; }
        }
    </style>
</head>

<body>
    <!-- Header -->
    <header>
        <div class="top-row container">
            <img src="https://www.x-workz.in/Logo.png" alt="Logo">

            <nav>
                <a href="addLocations?email=${dto.email}">Locations</a>
                <a href="addTimings?email=${dto.email}">Timings</a>
                <a href="addTrainType?email=${dto.email}">Add Train</a>
                <a href="addPriceList?email=${dto.email}">Price</a>
                <a href="readTrain?email=${dto.email}">View Data</a>
            </nav>

            <div class="d-flex align-items-center">
                <img src="getImage/${dto.fileName}" class="profile-img me-2" alt="img" width="90" data-bs-toggle="modal" data-bs-target="#imageModal" />
                <div class="dropdown">
                    <a class="btn btn-secondary dropdown-toggle dropdown-toggle-split mx-2" href="" role="button" id="dropdownMenuLink" data-bs-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                        ${dto.fname}
                    </a>
                    <div class="dropdown-menu dropdown-menu-end" aria-labelledby="${dto.fname}">
                        <a class="dropdown-item" href="profileUpdate?email=${dto.email}">Profile</a>
                        <a class="dropdown-item" href="loginOut">Log out</a>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Modal -->
    <div class="modal fade" id="imageModal" tabindex="-1" aria-labelledby="imageModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="background:#0b1220;color:#fff;">
                <div class="modal-header border-0">
                    <h5 class="modal-title" id="imageModalLabel">Profile Picture</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body text-center">
                    <img src="getImage/${dto.fileName}" class="img-fluid rounded" alt="Profile Image" />
                </div>
            </div>
        </div>
    </div>

    <div class="page-wrap">
        <div class="metro-card">
            <div class="train-line"><div class="train" aria-hidden="true"></div></div>

            <div class="d-flex justify-content-between align-items-center mb-2">
                <h5 class="page-title mb-0">
                    <span class="material-icons">train</span> ADD TRAIN TYPE & NUMBER
                </h5>
            </div>

            <div class="card">
                <div class="card-body">
                    <form action="addTrain/${dto.email}" method="post">
                        <div class="mb-3">
                            <label for="email" class="form-label" hidden>email</label>
                            <input type="text" name="email" id="email" class="form-control" placeholder="Enter the email" value="${dto.email}" hidden>
                        </div>

                        <div class="mb-3">
                            <label for="trainNumber" class="form-label">Train Number</label>
                            <input type="text" name="trainNumber" id="trainNumber" class="form-control" placeholder="Enter the Train Number" required />
                        </div>

                        <div class="mb-3">
                            <label for="addTrainType" class="form-label">Add Train Type</label>
                            <select name="trainType" id="trainType" class="form-control select2" required>
                                <option value="">Select Train Type</option>
                                <option value="Purple">Purple</option>
                                <option value="Green">Green</option>
                            </select>
                        </div>

                        <div class="mt-3">
                            <button type="submit" id="button" class="btn-metro btn btn-sm rounded-pill">Add</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <footer class="app-footer fixed-bottom text-center">
        <div class="container-fluid">
            <div class="row justify-content-center">
                <div class="col-md-6 text-center">
                    <p class="mb-0">Copyright &copy; 2024, All Rights Reserved</p>
                </div>
            </div>
        </div>
    </footer>

    <script type="text/javascript">
        $(document).ready(function () {
            $('.select2').select2();
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
            integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
            crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
            integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
            crossorigin="anonymous"></script>
</body>
</html>
