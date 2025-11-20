<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" %>
<%@ page isELIgnored="false" %>

<html lang="en">
<head>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
          crossorigin="anonymous">
    <link rel="icon" href="https://www.x-workz.in/Logo.png">
    <title>Add Timings</title>

    <!-- Material Icons + Poppins -->
    <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --neon: #38bdf8;
            --glass-bg: rgba(255,255,255,0.06);
            --glass-border: rgba(255,255,255,0.08);
            --card-shadow: 0 6px 30px rgba(2,6,23,0.6);
        }

        html, body { height: 100%; margin: 0; }
        body {
            background: radial-gradient(circle at top left, #0a0f1e, #0f1a33);
            color: #e2e8f0;
            font-family: 'Poppins', system-ui, -apple-system, "Segoe UI", Roboto, Arial;
            min-height: 100vh;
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

        /* page wrapper + metro card */
        .page-wrap { max-width: 620px; margin: 28px auto; padding: 0 16px; }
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
        @keyframes fadeSlideIn { from { opacity: 0; transform: translateY(22px); } to { opacity: 1; transform: translateY(0); } }

        /* train-line divider */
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

        /* title */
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

        /* inputs/selects */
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
            background-color: black !important;
            color: #fff !important;
            outline: none;
        }

        label.form-label { color: #cbd5e1; font-weight: 500; }

        /* radio adjustments */
        .form-check-input { width: 1.1rem; height: 1.1rem; border-radius: .35rem; }
        .form-check-label { color: #e2e8f0; }

        /* metro button */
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

        /* keep original card body visually transparent */
        .card { background-color: black; border: none; }
        .card-body { padding: 0; color: #e2e8f0; }

        footer.app-footer {
            background: rgba(15,23,42,0.9);
            color: #94a3b8;
            border-top: 1px solid rgba(255,255,255,0.04);
            padding: .9rem 1rem;
        }

        @media (max-width: 860px) {
            .profile-img { width:56px; height:56px; }
            nav { gap: .4rem; }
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

    <!-- Main content -->
    <div class="page-wrap">
        <div class="metro-card">
            <!-- neon train-line -->
            <div class="train-line"><div class="train" aria-hidden="true"></div></div>

            <div class="d-flex justify-content-between align-items-center mb-2">
                <h5 class="page-title mb-0">
                    <span class="material-icons">schedule</span> ADD TIMINGS
                </h5>
            </div>

            <div class="card">
                <div class="card-body">
                    <form action="timings/${dto.email}" method="post">
                        <div class="mb-3">
                            <label for="addTrainType" class="form-label">Add Train Type</label>
                            <select name="trainType" id="trainType" class="form-control" required>
                                <option value="">Select Train Type</option>
                                <option value="Purple">Purple</option>
                                <option value="Green">Green</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="trainNumber" class="form-label">Train Number*</label>
                            <input type="text" name="trainNumber" id="trainNumber" class="form-control" placeholder="Enter the Train Number">
                        </div>

                        <div>
                            <label for="email" class="form-label" hidden>email</label>
                            <input type="email" name="email" class="form-control" placeholder="please enter a email" value="${dto.email}" hidden>
                        </div>

                        <div class="mb-3">
                            <label for="from" class="form-label">Select From:</label>
                            <input type="time" name="fromTime" id="from" class="form-control" placeholder="Please Enter a From" required>
                        </div>

                        <div class="mb-3">
                            <label for="to" class="form-label">Select To:</label>
                            <input type="time" name="toTime" id="to" class="form-control" placeholder="Please Enter a From" required>
                        </div>

                        <div class="mb-3">
                            <label for="source" class="form-label">Select Source Station</label>
                            <select name="source" id="sourceId" class="form-control" required>
                                <option value="">Select Source Station</option>
                                <optgroup label="Purple Line">
                                    <option value="Baiyappanahalli">Baiyappanahalli</option>
                                    <option value="Indiranagar">Indiranagar</option>
                                    <option value="Halasuru">Halasuru</option>
                                    <option value="Trinity">Trinity</option>
                                    <option value="MG Road">M.G. Road</option>
                                    <option value="Cunningham Road">Cunningham Road</option>
                                    <option value="Shanthinagar">Shanthinagar</option>
                                    <option value="Lalbagh">Lalbagh</option>
                                    <option value="South End Circle">South End Circle</option>
                                    <option value="Jayanagar">Jayanagar</option>
                                    <option value="RV Road">Rashtreeya Vidyalaya Road (RV Road)</option>
                                    <option value="Banashankari">Banashankari</option>
                                    <option value="Yelachenahalli">Yelachenahalli</option>
                                    <option value="Silk Board">Silk Board</option>
                                    <option value="BTM Layout">BTM Layout</option>
                                    <option value="JP Nagar">J.P. Nagar</option>
                                    <option value="Kengeri">Kengeri</option>
                                </optgroup>
                                <optgroup label="Green Line">
                                    <option value="Nagasandra">Nagasandra</option>
                                    <option value="Dasarahalli">Dasarahalli</option>
                                    <option value="Jalahalli">Jalahalli</option>
                                    <option value="Peenya Industry">Peenya Industry</option>
                                    <option value="Peenya">Peenya</option>
                                    <option value="Goraguntepalya">Goraguntepalya</option>
                                    <option value="Yeshwanthpur">Yeshwanthpur</option>
                                    <option value="Sandal Soap Factory">Sandal Soap Factory</option>
                                    <option value="Mahalakshmi">Mahalakshmi</option>
                                    <option value="Rajajinagar">Rajajinagar</option>
                                    <option value="Kuvempu Road">Kuvempu Road</option>
                                    <option value="Srirampura">Srirampura</option>
                                    <option value="Mantri Square Sampige Road">Mantri Square Sampige Road</option>
                                    <option value="Krantivira Sangolli Rayanna">Krantivira Sangolli Rayanna (Majestic)</option>
                                    <option value="Chickpete">Chickpete</option>
                                    <option value="Krishna Rajendra Market">Krishna Rajendra Market</option>
                                    <option value="National College">National College</option>
                                    <option value="Lalbagh">Lalbagh</option>
                                    <option value="South End Circle">South End Circle</option>
                                    <option value="Jayanagar">Jayanagar</option>
                                    <option value="Rashtreeya Vidyalaya Road">Rashtreeya Vidyalaya Road</option>
                                    <option value="Banashankari">Banashankari</option>
                                    <option value="Jaya Prakash Nagar">Jaya Prakash Nagar</option>
                                    <option value="Yelachenahalli">Yelachenahalli</option>
                                    <option value="Anjanapura">Anjanapura</option>
                                </optgroup>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="destination" class="form-label">Select Destination Station</label>
                            <select name="destination" onBlur="destination()" id="destinationId" class="form-control" required>
                                <option value="">Select Destination Station</option>
                                <optgroup label="Purple Line">
                                    <option value="Baiyappanahalli">Baiyappanahalli</option>
                                    <option value="Indiranagar">Indiranagar</option>
                                    <option value="Halasuru">Halasuru</option>
                                    <option value="Trinity">Trinity</option>
                                    <option value="MG Road">M.G. Road</option>
                                    <option value="Cunningham Road">Cunningham Road</option>
                                    <option value="Shanthinagar">Shanthinagar</option>
                                    <option value="Lalbagh">Lalbagh</option>
                                    <option value="South End Circle">South End Circle</option>
                                    <option value="Jayanagar">Jayanagar</option>
                                    <option value="RV Road">Rashtreeya Vidyalaya Road (RV Road)</option>
                                    <option value="Banashankari">Banashankari</option>
                                    <option value="Yelachenahalli">Yelachenahalli</option>
                                    <option value="Silk Board">Silk Board</option>
                                    <option value="BTM Layout">BTM Layout</option>
                                    <option value="JP Nagar">J.P. Nagar</option>
                                    <option value="Kengeri">Kengeri</option>
                                </optgroup>
                                <optgroup label="Green Line">
                                    <option value="Nagasandra">Nagasandra</option>
                                    <option value="Dasarahalli">Dasarahalli</option>
                                    <option value="Jalahalli">Jalahalli</option>
                                    <option value="Peenya Industry">Peenya Industry</option>
                                    <option value="Peenya">Peenya</option>
                                    <option value="Goraguntepalya">Goraguntepalya</option>
                                    <option value="Yeshwanthpur">Yeshwanthpur</option>
                                    <option value="Sandal Soap Factory">Sandal Soap Factory</option>
                                    <option value="Mahalakshmi">Mahalakshmi</option>
                                    <option value="Rajajinagar">Rajajinagar</option>
                                    <option value="Kuvempu Road">Kuvempu Road</option>
                                    <option value="Srirampura">Srirampura</option>
                                    <option value="Mantri Square Sampige Road">Mantri Square Sampige Road</option>
                                    <option value="Krantivira Sangolli Rayanna">Krantivira Sangolli Rayanna (Majestic)</option>
                                    <option value="Chickpete">Chickpete</option>
                                    <option value="Krishna Rajendra Market">Krishna Rajendra Market</option>
                                    <option value="National College">National College</option>
                                    <option value="Lalbagh">Lalbagh</option>
                                    <option value="South End Circle">South End Circle</option>
                                    <option value="Jayanagar">Jayanagar</option>
                                    <option value="Rashtreeya Vidyalaya Road">Rashtreeya Vidyalaya Road</option>
                                    <option value="Banashankari">Banashankari</option>
                                    <option value="Jaya Prakash Nagar">Jaya Prakash Nagar</option>
                                    <option value="Yelachenahalli">Yelachenahalli</option>
                                    <option value="Anjanapura">Anjanapura</option>
                                </optgroup>
                            </select>
                        </div>

                        <div class="mb-2">
                            <label class="form-label">Day of the Week</label>
                            <div class="mb-3">
                                <input class="form-check-input" type="radio" name="dayOfTheWeek" id="regularDayId" value="MondayToFriday">
                                <label class="form-check-label" for="regularDayId">Monday To Friday</label>
                                <br>
                                <input class="form-check-input" type="radio" name="dayOfTheWeek" id="sundayId" value="Sunday">
                                <label class="form-check-label" for="sundayId">Sunday</label>
                                <br>
                                <input class="form-check-input" type="radio" name="dayOfTheWeek" id="holidayId" value="Holiday">
                                <label class="form-check-label" for="holidayId">Holiday</label>
                            </div>
                        </div>

                        <div class="mt-3">
                            <button type="submit" id="button" class="btn-metro btn btn-sm rounded-pill">Add</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer (preserves original placement) -->
    <footer class="app-footer text-center">
        <div class="container-fluid">
            <div class="row justify-content-center">
                <div class="col-md-6 text-center">
                    <p class="mb-0">Copyright &copy; 2024, All Rights Reserved</p>
                </div>
            </div>
        </div>
    </footer>

    <script type="text/javascript">
        const destination = () => {
            let source = document.getElementById("sourceId").value;
            let destination = document.getElementById("destinationId").value;
            let button = document.getElementById("button");
            console.log("source: " + source);
            console.log("destination: " + destination);
            if (source === destination) {
                button.disabled = true;  // Disable the button
            } else {
                button.disabled = false;  // Enable the button
            }
        }
        document.getElementById("sourceId").addEventListener("change", destination);
        document.getElementById("destinationId").addEventListener("change", destination);
    </script>

    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
            integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
            crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
            integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
            crossorigin="anonymous"></script>
</body>
</html>
