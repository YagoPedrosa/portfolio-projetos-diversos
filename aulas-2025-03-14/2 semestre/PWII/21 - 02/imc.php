<html>
    <body>
        <?php $imc = (number_format(($_POST["peso"]/($_POST["altura"]*$_POST["altura"])), 2));?>

        <?php
            if($imc < 50){
                echo("Magreza");
            }elseif($imc < 24.9){
                echo("Normal");
            }
        ?>
    </body>
</html>