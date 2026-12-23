
<?php

$passwordAdmin = 'Admin123';
$passwordPegawai = 'pegawai123';

echo "HASH ADMIN:<br>";
echo password_hash($passwordAdmin, PASSWORD_DEFAULT);

echo "<br><br>HASH PEGAWAI:<br>";
echo password_hash($passwordPegawai, PASSWORD_DEFAULT);

?>
