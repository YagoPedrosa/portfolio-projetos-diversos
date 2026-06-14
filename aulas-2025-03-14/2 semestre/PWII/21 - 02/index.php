<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1.0">
		<title>Document</title>
	</head>
	<body>
	<?php
			//A media

			$n1 = 2;
			$n2 = 4;
			$n3 = 5;
			$n4 = 4;

			echo("A média é: ".($n1 + $n2 + $n3 + $n4)/4);
			
			echo"<br>";
			echo"<br>";

			//O raio

			$raio = 5;

			echo("A area é: ".($raio*$raio)*pi());

			echo"<br>";
			echo"<br>";

			$f = 50;

			echo("A temperatura em Celsius é: ".(5*(($f - 32)/9))."º");

			echo"<br>";
			echo"<br>";
	?>

	<form action="../form.php" method="POST">
		Name: <input type="text" name="name"><br>
		E-mail: <input type="text" name="email"><br>
		<input type="submit">
	</form>

	<br>
	<br>

	<form action="../celsius.php" method="POST">
		Celius: <input type="number" name="far"><br>
		<input type="submit">
	</form>

	<br>
	<br>

	<form action="../celsius.php" method="POST">
		Celius: <input type="number" name="far"><br>
		<input type="submit">
	</form>
	
	<br>
	<br>

	<form action="../imc.php" method="POST">
		Seu Peso: <input type="text" name="peso"><br>
		Sua Altura: <input type="text" name="altura"><br>
		<input type="submit">
	</form>

	<br>
	<br>

	<form action="../litroDeTinta.php" method="POST">
		Area: <input type="text" name="area"><br>
		<input type="submit">
	</form>


	
	</body>
</html>