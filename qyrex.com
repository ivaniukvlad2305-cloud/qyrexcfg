<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<title>qyrexcfg.com</title>

<style>

body{
background:#050505;
font-family:Arial;
color:white;
margin:0;
text-align:center;
}

header{
padding:30px;
font-size:34px;
font-weight:bold;

background:linear-gradient(90deg,#00e5ff,#a200ff);
-webkit-background-clip:text;
color:transparent;

}

.lang{
position:absolute;
top:20px;
right:20px;
}

.lang button{
background:#111;
border:none;
color:white;
padding:6px 12px;
margin:3px;
cursor:pointer;
}

.store{

display:flex;
justify-content:center;
flex-wrap:wrap;
gap:40px;
padding:40px;

}

.card{

background:#111;
padding:25px;
border-radius:12px;
width:260px;

box-shadow:0 0 25px rgba(0,255,255,0.1);

transition:0.3s;

}

.card:hover{

transform:translateY(-8px);

box-shadow:0 0 35px rgba(0,255,255,0.3);

}

.price{

margin:10px;
font-size:20px;

}

.terms{

margin-top:40px;
max-width:600px;
margin-left:auto;
margin-right:auto;

font-size:14px;

opacity:0.8;

}

footer{

margin-top:40px;
opacity:0.5;

}

</style>

</head>

<body>

<header id="title">QyrexCFG Store</header>

<div class="lang">

<button onclick="setLang('en')">EN</button>
<button onclick="setLang('ru')">RU</button>

</div>


<div class="store">

<div class="card">

<h3>Rockstar 2.0</h3>

<p>Minecraft config</p>

<div class="price">$2</div>

<div id="paypal1"></div>

</div>


<div class="card">

<h3>Nursultan Client</h3>

<p>Minecraft config</p>

<div class="price">$2</div>

<div id="paypal2"></div>

</div>


<div class="card">

<h3>Essence Client</h3>

<p>Minecraft config</p>

<div class="price">$2</div>

<div id="paypal3"></div>

</div>

</div>


<div class="terms">

<h3 id="termsTitle">Terms of Service</h3>

<p id="termsText">

All products sold on this website are digital products.

</p>

<label>

<input type="checkbox" id="agree">

<span id="agreeText">I agree to the Terms of Service</span>

</label>

<p>

<a href="rules.html" style="color:#00e5ff;">Read full rules</a>

</p>

</div>


<footer>

© 2026 qyrexcfg.com

</footer>


<script src="https://www.paypal.com/sdk/js?client-id=AS3Ztate2M5P29z3ThUrn23DiHFdfMeczqPYH0Bit3V-KKgv_gh2J7RT5JkBxdbKhhNkMyUwL0nc2V-E&currency=USD"></script>

<script>

function checkTerms(){

return document.getElementById("agree").checked

}

function createPayPal(id,price,download){

paypal.Buttons({

createOrder:function(data,actions){

if(!checkTerms()){

alert("You must agree to the Terms")

return

}

return actions.order.create({

purchase_units:[{

amount:{value:price}

}]

})

},

onApprove:function(data,actions){

return actions.order.capture().then(function(details){

window.location.href=download

})

}

}).render(id)

}

createPayPal("#paypal1","2.00","download-rockstar.html")

createPayPal("#paypal2","2.00","download-nursultan.html")

createPayPal("#paypal3","2.00","download-essence.html")



function setLang(lang){

if(lang=="ru"){

document.getElementById("termsTitle").innerText="Правила"

document.getElementById("agreeText").innerText="Я согласен с правилами"

}

else{

document.getElementById("termsTitle").innerText="Terms of Service"

document.getElementById("agreeText").innerText="I agree to the Terms of Service"

}

}

</script>

</body>
</html>
