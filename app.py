from flask import Flask, render_template, request, redirect, url_for, session, flash
import mysql.connector

app = Flask(__name__)
app.secret_key = 'kunci_rahasia_ibnu_123'

def get_db_connection_ibnu():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="",
        database="tugas_akhir_ibnuramadhan"
    )

@app.route('/')
def home_ibnu():
    if 'id_user_ibnu' in session:
        return redirect(url_for('dashboard_ibnu'))
    return redirect(url_for('login_ibnu'))

@app.route('/login_ibnu', methods=['GET', 'POST'])
def login_ibnu():
    if request.method == 'POST':
        id_user_input = request.form['id_user_ibnu']
        password_input = request.form['password_ibnu']
        
        conn = get_db_connection_ibnu()
        cursor = conn.cursor(dictionary=True)
        query = "SELECT * FROM user_ibnu WHERE id_user_ibnu = %s AND password_ibnu = %s"
        cursor.execute(query, (id_user_input, password_input))
        user = cursor.fetchone()
        cursor.close()
        conn.close()

        if user:
            # SIMPAN DATA KE SESSION
            session['id_user_ibnu'] = user['id_user_ibnu']
            session['nama_ibnu'] = user['nama_ibnu']
            session['role_ibnu'] = user['role_ibnu'] # simpan role (admin/nasabah)

            # CEK ROLE UNTUK REDIRECT
            if user['role_ibnu'] == 'admin':
                return redirect(url_for('admin_dashboard_ibnu'))
            else:
                return redirect(url_for('dashboard_ibnu'))
        else:
            flash('ID atau Password salah!')
    return render_template('login_ibnu.html')

@app.route('/register_ibnu', methods=['GET', 'POST'])
def register_ibnu():
    if request.method == 'POST':
        id_user = request.form['id_user_ibnu']
        nama = request.form['nama_ibnu']
        password = request.form['password_ibnu']
        
        conn = get_db_connection_ibnu()
        cursor = conn.cursor()
        try:
            # Simpan ke tabel user
            cursor.execute("INSERT INTO user_ibnu (id_user_ibnu, nama_ibnu, role_ibnu, password_ibnu) VALUES (%s, %s, 'nasabah', %s)", 
                           (id_user, nama, password))
            # Buat record saldo awal
            cursor.execute("INSERT INTO saldo_ibnu (id_user_ibnu, saldo_ibnu) VALUES (%s, 0)", (id_user,))
            conn.commit()
            flash('Registrasi Berhasil! Silakan Login.')
            return redirect(url_for('login_ibnu'))
        except:
            conn.rollback()
            flash('ID User sudah digunakan!')
        finally:
            cursor.close()
            conn.close()
    return render_template('register_ibnu.html')

@app.route('/admin/dashboard')
def admin_dashboard_ibnu():
    # Proteksi: Hanya role admin yang bisa masuk
    if 'id_user_ibnu' not in session or session.get('role_ibnu') != 'admin':
        flash('Akses ditolak! Halaman ini hanya untuk Admin.')
        return redirect(url_for('login_ibnu'))

    conn = get_db_connection_ibnu()
    cursor = conn.cursor(dictionary=True)

    # 1. Ambil Semua Daftar Nasabah & Saldo mereka
    query_nasabah = """
        SELECT u.id_user_ibnu, u.nama_ibnu, s.saldo_ibnu 
        FROM user_ibnu u 
        LEFT JOIN saldo_ibnu s ON u.id_user_ibnu = s.id_user_ibnu 
        WHERE u.role_ibnu = 'nasabah'
    """
    cursor.execute(query_nasabah)
    daftar_nasabah_ibnu = cursor.fetchall()

    # 2. Ambil Semua Log Kegiatan (Riwayat Transaksi dari semua nasabah)
    query_log = """
        SELECT t.tanggal_setor_ibnu, u.nama_ibnu, j.nama_jenis_ibnu, t.jumlah_unit_ibnu, t.total_harga_ibnu 
        FROM transaksi_setor_ibnu t
        JOIN user_ibnu u ON t.id_user_ibnu = u.id_user_ibnu
        JOIN jenis_sampah_ibnu j ON t.id_jenis_ibnu = j.id_jenis_ibnu
        ORDER BY t.tanggal_setor_ibnu DESC
    """
    cursor.execute(query_log)
    log_kegiatan_ibnu = cursor.fetchall()

    cursor.close()
    conn.close()
    
    return render_template('admin_ibnu.html', 
                           nasabah=daftar_nasabah_ibnu, 
                           logs=log_kegiatan_ibnu)

@app.route('/dashboard')
def dashboard_ibnu():
    if 'id_user_ibnu' not in session:
        return redirect(url_for('login_ibnu'))

    id_user = session['id_user_ibnu']
    conn = get_db_connection_ibnu()
    cursor = conn.cursor(dictionary=True)

    # Ambil Data Saldo
    cursor.execute("SELECT saldo_ibnu FROM saldo_ibnu WHERE id_user_ibnu = %s", (id_user,))
    data_saldo = cursor.fetchone()
    saldo = data_saldo['saldo_ibnu'] if data_saldo else 0

    # Ambil Riwayat Setor
    query_history = """
        SELECT t.tanggal_setor_ibnu, j.nama_jenis_ibnu, t.jumlah_unit_ibnu, t.total_harga_ibnu 
        FROM transaksi_setor_ibnu t 
        JOIN jenis_sampah_ibnu j ON t.id_jenis_ibnu = j.id_jenis_ibnu 
        WHERE t.id_user_ibnu = %s 
        ORDER BY t.tanggal_setor_ibnu DESC
    """
    cursor.execute(query_history, (id_user,))
    history = cursor.fetchall()

    cursor.close()
    conn.close()
    return render_template('index_ibnu.html', nama_ibnu=session['nama_ibnu'], saldo_ibnu=saldo, list_transaksi_ibnu=history)

@app.route('/logout_ibnu')
def logout_ibnu():
    session.clear()
    return redirect(url_for('login_ibnu'))

if __name__ == '__main__':
    app.run(debug=True)