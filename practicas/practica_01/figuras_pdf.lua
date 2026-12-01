-- Usar las figuras vectoriales originales en el PDF y los PNG en HTML.
function Image(image)
  if FORMAT:match('latex') and image.src:match('resultados/ejercicio_0[1-5]%.png$') then
    image.src = image.src:gsub('%.png$', '.pdf')
  end
  return image
end
