
<?php

// 1. VARIABLES ET TYPES

$name = "Soulaimane";
$age = 21;
$income = 5000;
$expense = 1500;
$balance = 3500;
$is_valid = true;
$description = null;

var_dump($name);
var_dump($age);
var_dump($income);
var_dump($is_valid);
var_dump($description);


// 2. ECHO ET PRINT

echo "Bonjour PHP";
print "Bienvenue dans Money Tracker";

echo "Bonjour";
echo " PHP";

print "Bonjour";
print " PHP";


// 3. CONCATENATION

$amount = 250;
$type = "expense";

echo "Montant : " . $amount . " DH";
echo "Type : " . $type;

$message = "Transaction : " . $amount . " DH";
echo $message;


// 4. OPERATEURS ARITHMETIQUES

$total = 100 + 50;
$difference = 100 - 50;
$product = 10 * 5;
$division = 100 / 5;
$remainder = 10 % 3;
$power = 2 ** 3;


// 5. OPERATEURS DE COMPARAISON

var_dump(100 == "100");
var_dump(100 === "100");
var_dump(100 != 50);
var_dump(100 > 50);
var_dump(100 < 50);
var_dump(100 >= 100);
var_dump(100 <= 100);


// 6. OPERATEURS LOGIQUES

$amount = 500;
$type = "expense";

var_dump($amount > 0 && $type == "expense");
var_dump($amount > 0 || $type == "income");
var_dump(!false);


// 7. CONDITIONS

$amount = 500;

if ($amount > 1000) {
    echo "Grande transaction";
} elseif ($amount > 0) {
    echo "Petite transaction";
} else {
    echo "Montant invalide";
}


// 8. BOUCLE WHILE

$i = 1;

while ($i <= 3) {
    echo $i;
    $i++;
}


// 9. BOUCLE FOR

for ($i = 1; $i <= 3; $i++) {
    echo $i;
}


// 10. TABLEAU INDEXE

$categories = ["Food", "Transport", "Sport"];

echo $categories[0];

$categories[] = "Travel";
$categories[1] = "Shopping";

unset($categories[2]);


// 11. TABLEAU ASSOCIATIF

$transaction = [
    "amount" => 250,
    "description" => "Restaurant",
    "type" => "expense"
];

echo $transaction["amount"];
echo $transaction["description"];


// 12. FOREACH

foreach ($categories as $category) {
    echo $category . "<br>";
}

foreach ($transaction as $key => $value) {
    echo $key . " : " . $value . "<br>";
}


// 13. TABLEAU MULTIDIMENSIONNEL

$transactions = [
    [
        "amount" => 250,
        "description" => "Restaurant",
        "type" => "expense"
    ],
    [
        "amount" => 5000,
        "description" => "Salary",
        "type" => "income"
    ]
];

foreach ($transactions as $transaction) {
    echo $transaction["description"] . "<br>";
}


// 14. FONCTIONS

function calculateBalance($income, $expense) {
    return $income - $expense;
}

$balance = calculateBalance(5000, 1500);

echo $balance;


// 15. FONCTION AVEC PARAMETRE PAR DEFAUT

function showAmount($amount, $currency = "DH") {
    echo $amount . " " . $currency;
}

showAmount(250);
showAmount(100, "EUR");


// 16. FONCTION DE VALIDATION

function isValidAmount($amount) {
    if (!is_numeric($amount) || $amount <= 0) {
        return false;
    }

    return true;
}

if (isValidAmount(250)) {
    echo "Montant valide";
} else {
    echo "Montant invalide";
}


// 17. FONCTIONS UTILES

$amounts = [100, 250, 500];

echo count($amounts);
echo array_sum($amounts);

var_dump(in_array(250, $amounts));

array_push($amounts, 700);
array_pop($amounts);

sort($amounts);

?>
