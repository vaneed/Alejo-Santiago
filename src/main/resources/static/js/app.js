(() => {
const API = (window.CAMACHOS_API_URL || "").replace(/\/$/, "");
const money = value => new Intl.NumberFormat("es-CO",{style:"currency",currency:"COP",maximumFractionDigits:0}).format(Number(value||0));
const normalize = value => (value||"").normalize("NFD").replace(/[\u0300-\u036f]/g,"").toLowerCase().replace(/[^a-z0-9]+/g," ").trim();
let products=[],cart={},ready=false;
const $=id=>document.getElementById(id);
const cartDrawer=$("cart-drawer"), overlay=$("overlay"), checkoutModal=$("checkout-modal"), successModal=$("success-modal");
const cartKey="camachos_cart_v1";

function loadCart(){
 try{cart=JSON.parse(localStorage.getItem(cartKey)||"{}")||{};}catch{cart={};}
}
function saveCart(){localStorage.setItem(cartKey,JSON.stringify(cart));}
function escapeHtml(value){
 return String(value??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));
}
function cartEntries(){return Object.values(cart).filter(x=>x.cantidad>0);}
function cartTotal(){return cartEntries().reduce((sum,x)=>sum+x.precio*x.cantidad,0);}
function renderCart(){
 updateStock();
 const entries=cartEntries(), container=$("cart-items");
 $("cart-count").textContent=entries.reduce((s,x)=>s+x.cantidad,0);
 $("cart-total").textContent=money(cartTotal());$("checkout-total").textContent=money(cartTotal());
 $("checkout-btn").disabled=!ready||!entries.length;
 if(!entries.length){container.innerHTML='<p class="empty-cart">Tu carrito está esperando algo severo. 🍔</p>';return;}
 container.innerHTML="";
 entries.forEach(item=>{
  const row=document.createElement("div");row.className="camachos-cart-row";
  row.innerHTML=`<div><h4>${escapeHtml(item.nombre)}</h4><small>${money(item.precio)} c/u</small>
   <div class="camachos-cart-controls"><button data-minus="${item.idProducto}" aria-label="Restar">−</button><b>${item.cantidad}</b><button data-plus="${item.idProducto}" aria-label="Sumar">+</button><button class="remove" data-remove="${item.idProducto}">Eliminar</button></div></div>
   <strong class="cart-row-price">${money(item.precio*item.cantidad)}</strong>`;
  container.appendChild(row);
 });
 container.querySelectorAll("[data-minus]").forEach(b=>b.addEventListener("click",()=>changeQuantity(Number(b.dataset.minus),-1)));
 container.querySelectorAll("[data-plus]").forEach(b=>b.addEventListener("click",()=>changeQuantity(Number(b.dataset.plus),1)));
 container.querySelectorAll("[data-remove]").forEach(b=>b.addEventListener("click",()=>{delete cart[b.dataset.remove];saveCart();renderCart();}));
}
function changeQuantity(id,delta){
 const item=cart[id];if(!item)return;
 const next=item.cantidad+delta;
 if(next<=0)delete cart[id];
 else if(next<=item.stock)item.cantidad=next;
 saveCart();renderCart();
}
function showCart(){cartDrawer.classList.add("open");overlay.classList.add("open");}
function hidePanels(){
 cartDrawer.classList.remove("open");overlay.classList.remove("open");
 checkoutModal.classList.remove("open");successModal.classList.remove("open");
}
function showCheckout(){
 if(!ready||!cartEntries().length)return;
 cartDrawer.classList.remove("open");checkoutModal.classList.add("open");
 $("form-error").textContent="";$("checkout-total").textContent=money(cartTotal());
}
const status=$("menu-status");
const cards=[...document.querySelectorAll("li.type-product")];
const key=(name,category)=>normalize(category)+"|"+normalize(name);
const catalog=new Map();
const observer=new IntersectionObserver(entries=>{
 for(const {target,isIntersecting} of entries)if(isIntersecting){
  target.classList.remove("elementor-invisible");
  target.classList.add("animated","fadeInRight");
  observer.unobserve(target);
 }
});
document.querySelectorAll(".elementor-invisible").forEach(el=>observer.observe(el));
document.querySelector('a[href="#carnes"]')?.closest("li").remove();

document.querySelectorAll(".main-nav a").forEach(link=>link.addEventListener("click",()=>{
 document.querySelector(".main-nav-container")?.classList.remove("active");
}));
const search=$("search-input"),results=$("search-results");
function searchMenu(){
 const q=normalize(search.value);
 results.replaceChildren();
 if(!q)return;
 for(const p of products.filter(p=>normalize(p.nombre+" "+p.categoria).includes(q))){
  const button=document.createElement("button");
  button.type="button";
  button.disabled=p.stock<=(cart[p.idProducto]?.cantidad||0);
  button.textContent=p.nombre+" · "+money(p.precio)+(button.disabled?" · Sin disponibilidad":" +");
  button.onclick=()=>{
   cart[p.idProducto]={...p,cantidad:(cart[p.idProducto]?.cantidad||0)+1};
   search.value="";
   saveCart();renderCart();
  };
  results.appendChild(button);
 }
 if(!results.childElementCount)results.textContent="Sin resultados";
}
search.addEventListener("input",searchMenu);

function syncQuantity(input){
 const value=input.valueAsNumber;
 input.parentElement.querySelector(".qty-down").disabled=input.disabled||value<=1;
 input.parentElement.querySelector(".qty-up").disabled=input.disabled||value>=Number(input.max);
}

function setupQuantity(input){
 for(const [direction,label,symbol] of [["down","Restar una unidad","−"],["up","Sumar una unidad","+"]]){
  const button=document.createElement("button");
  button.type="button";
  button.className="qty-"+direction;
  button.textContent=symbol;
  button.setAttribute("aria-label",label);
  button.disabled=true;
  button.addEventListener("click",()=>{
   if(direction==="up")input.stepUp();
   else input.stepDown();
   syncQuantity(input);
  });
  if(direction==="up")input.after(button);
  else input.before(button);
 }
 input.addEventListener("input",()=>syncQuantity(input));
}

function updateStock(){
 searchMenu();
 for(const [form,p] of catalog){
  const available=p?Math.max(0,p.stock-(cart[p.idProducto]?.cantidad||0)):0;
  const button=form.querySelector(".single_add_to_cart_button");
  button.disabled=!available;
  button.textContent=available?"Añadir al carrito":p?.stock?"Máximo en el carrito":"Agotado";
  const input=form.elements.quantity;
  input.max=available;
  input.disabled=!available;
  if(input.valueAsNumber>available)input.value=1;
  syncQuantity(input);
 }
}
for(const card of cards){
 const preview=card.querySelector(".wpb_wl_preview");
 const link=card.querySelector(".woocommerce-LoopProduct-link");
 link.addEventListener("click",e=>{e.preventDefault();preview.click()});
 const form=card.querySelector("form.cart");
 setupQuantity(form.elements.quantity);
 form.addEventListener("submit",e=>{
  e.preventDefault();
  const p=catalog.get(form);
  if(!p)return;
  const id=p.idProducto;
  const qty=form.elements.quantity.valueAsNumber;
  const cantidad=(cart[id]?.cantidad||0)+qty;
  if(!Number.isInteger(qty)||qty<1||cantidad>p.stock)return;
  cart[id]={idProducto:id,nombre:p.nombre,precio:Number(p.precio),stock:p.stock,cantidad};
  form.reset();
  saveCart();renderCart();
  jQuery.magnificPopup.close();
  showCart();
 });
}

async function loadMenu(){
 ready=false;
 status.textContent="Cargando menú…";
 try{
  const response=await fetch(API+"/api/productos",{cache:"no-store"});
  if(!response.ok)throw Error(response.status);
  products=await response.json();
  const lookup=new Map(products.map(p=>[key(p.nombre,p.categoria),p]));
  for(const card of cards){
   const category=[...card.classList].find(c=>c.startsWith("product_cat-")).slice(12);
   const name=card.querySelector(".wpb_wl_product_title").textContent;
   const p=lookup.get(key(name,category));
   catalog.set(card.querySelector("form.cart"),p);
   card.hidden=!p;
   card.style.setProperty("display",p?"":"none","important");
   if(!p)continue;
   card.querySelectorAll(".price").forEach(price=>{
    price.innerHTML='<span class="woocommerce-Price-amount amount"><bdi><span class="woocommerce-Price-currencySymbol">$</span>&nbsp;'+Number(p.precio).toLocaleString("es-CO")+'</bdi></span>';
   });
   const desc=card.querySelector(".woocommerce-product-details__short-description");
   if(desc&&p.descripcion)desc.textContent=p.descripcion;
  }
  const previous=cartEntries();
  cart={};
  for(const item of previous){
   const p=products.find(p=>p.idProducto===item.idProducto);
   if(p?.stock>0&&Number.isInteger(item.cantidad))cart[p.idProducto]={...p,cantidad:Math.min(item.cantidad,p.stock)};
  }
  ready=true;saveCart();renderCart();
  status.textContent=[...catalog.values()].some(Boolean)?"":"No hay productos del menú disponibles.";
 }catch(error){
  console.error(error);
  status.innerHTML='No se pudo consultar el menú. <button type="button">Reintentar</button>';
  status.querySelector("button").onclick=loadMenu;
  $("checkout-btn").disabled=true;
 }
}
document.addEventListener("keydown",e=>{if(e.key==="Escape")hidePanels()});
$("open-cart").addEventListener("click",showCart);
$("close-cart").addEventListener("click",hidePanels);
overlay.addEventListener("click",hidePanels);
$("checkout-btn").addEventListener("click",showCheckout);
$("close-checkout").addEventListener("click",hidePanels);
$("finish-order").addEventListener("click",()=>{hidePanels();window.scrollTo({top:0,behavior:"smooth"});});
$("checkout-form").addEventListener("submit",async event=>{
 event.preventDefault();
 const form=event.currentTarget, data=new FormData(form);
 const items=cartEntries().map(item=>({idProducto:item.idProducto,cantidad:item.cantidad}));
 if(!items.length){$("form-error").textContent="Agrega productos antes de confirmar.";return;}
 const documentValue=String(data.get("documentoCliente")||"").trim();
 const payload={
  nombreCompleto:String(data.get("nombreCompleto")).trim(),
  documentoCliente:documentValue?Number(documentValue):null,
  telefono:String(data.get("telefono")).trim(),
  direccionEntrega:String(data.get("direccionEntrega")).trim(),
  metodoPago:data.get("metodoPago"),
  items
 };
 const submit=$("submit-order");submit.disabled=true;submit.textContent="PROCESANDO...";
 $("form-error").textContent="";
 try{
  const response=await fetch(`${API}/api/pedidos`,{method:"POST",headers:{"Content-Type":"application/json"},body:JSON.stringify(payload)});
  const result=await response.json().catch(()=>({message:"Respuesta inválida del servidor."}));
  if(!response.ok)throw new Error(result.message||"No se pudo registrar el pedido.");
  cart={};saveCart();renderCart();form.reset();checkoutModal.classList.remove("open");
  $("success-message").textContent=`Tu pedido #${result.idPedido} fue recibido. Total: ${money(result.total)}. ¡Gracias por elegir Camachos!`;
  successModal.classList.add("open");
  await loadMenu();
 }catch(error){$("form-error").textContent=error.message;}
 finally{submit.disabled=false;submit.innerHTML='CONFIRMAR PEDIDO <span>→</span>';}
});
loadCart();loadMenu();renderCart();

})();