-- Permite cortes visuales en rutas y hashes largos sin añadir espacios al texto.
function Code(el)
  if FORMAT ~= 'latex' or #el.text <= 30 or el.text:find('[^%g%s]') then
    return nil
  end
  local partes = {}
  for i = 1, #el.text, 10 do
    if i > 1 then table.insert(partes, pandoc.RawInline('latex', '\\allowbreak{}')) end
    table.insert(partes, pandoc.Code(el.text:sub(i, i + 9), el.attr))
  end
  return partes
end

-- Normaliza menciones editoriales, preservando bloques literales y citas.
function Str(el)
  local texto = el.text:gsub('%f[%a]Agy%f[%A]', 'Antigravity')
  if texto ~= el.text then return pandoc.Str(texto) end
  return nil
end

return {{traverse = 'topdown', Code = Code, Str = Str,
         BlockQuote = function(el) return el, false end}}
