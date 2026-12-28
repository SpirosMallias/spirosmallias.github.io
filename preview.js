document.querySelectorAll('.preview img').forEach(image=>{
  const fallback=()=>image.classList.add('failed');
  image.addEventListener('error',fallback);
  if(image.complete && image.naturalWidth===0) fallback();
});
