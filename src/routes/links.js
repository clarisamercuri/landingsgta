const express = require('express');
const router = express.Router();


router.post('/enviarcontacto', async (req, res) => {
    const pool = require('../database')

  const fecha_ingreso = new Date().toISOString().slice(0, 19).replace('T', ' ');

const contactorecibido = {
    nombre: req.body.nombre,
    email: req.body.email,
    telefono: req.body.telefono,
    mensaje: req.body.mensaje,
    fecha: fecha_ingreso,
    resuelto: 0
}
 await pool.query('INSERT INTO contactos set ?', [contactorecibido]);

   req.flash('success', 'Mensaje enviado correctamente!');
    res.redirect('/')
});


module.exports = router;