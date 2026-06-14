<html>
    <body>
        <?php
            $lTinta = $_POST["area"]/6;
            $pLata = 80.0;
            $pGalao = 25.0;
            $capLata = 18;
            $capGalao = 3.6;

            $latas = $lTinta / $capLata;
            $galoes = $lTinta / $capGalao;
            $totalLata = $latas * $pLata;
            $totalGalao = $galoes * $pGalao;

            echo("Comprando apenas latas de 18 litros você vai utilizar: ". (round($lTinta / $capLata, 1)*10) . " que custa R$ " . $pLata * number_format(($lTinta/18), 3));
        ?>
    </body>
</html>