# Orientações do projeto

Este repositório contém o livro **Jurimetria: dados, métodos e evidência para o Direito**, de Alexandre Nicolella e José de Jesus Filho.

## Fontes de orientação

Antes de iniciar qualquer trabalho, leia:

1. `PROJETO.md` — objetivo, escopo e percurso do livro;
2. `REGRAS-DE-TRABALHO.md` — método de colaboração e limites de atuação;
3. `DECISOES.md` — decisões editoriais consolidadas;
4. `FONTES.md` — materiais autorizados para consulta.

Em caso de divergência, siga primeiro a instrução mais recente expressamente dada pelos autores; depois, `DECISOES.md`, `REGRAS-DE-TRABALHO.md`, `PROJETO.md` e `FONTES.md`, nessa ordem. Não altere as fontes externas ou as pastas usadas como referência.

## Método obrigatório

- Trabalhe passo a passo e, sempre que possível, trate apenas uma questão ou um capítulo por vez.
- Antes de alterar conteúdo, identifique os arquivos envolvidos, compare o texto-base com o capítulo atual e apresente a proposta aos autores.
- Aguarde aprovação expressa antes de mudanças editoriais relevantes, reorganizações, cortes ou acréscimos.
- Use o material original indicado pelos autores como texto-base. Preserve sua sequência, exemplos, códigos e profundidade.
- Não resuma, suprima ou reescreva amplamente o texto-base sem autorização.
- Faça apenas correções marginais necessárias para clareza, atualização técnica, integração ao livro ou funcionamento dos códigos.
- Materiais complementares devem ser analisados comparativamente e incorporados somente após aprovação.
- Não mencione no livro o curso ou a instituição em que o material de referência foi anteriormente utilizado.
- Atribua dados, imagens e referências às suas fontes efetivas; não invente origem, autoria, URL ou informação bibliográfica.
- Depois de cada alteração, informe exatamente o que mudou e o que ainda depende de revisão.

## Validação

- Execute códigos somente quando isso fizer parte da etapa aprovada.
- Renderize capítulos ou o livro apenas mediante autorização expressa.
- Ao renderizar, verifique erros do Quarto, arquivos em `docs`, imagens, links, navegação e apresentação visual.
- Uma renderização local bem-sucedida não autoriza publicação.

### CSS do tema e páginas sem estilo

- O Quarto grava o CSS do tema em `docs/site_libs/bootstrap/` com um hash no nome (por exemplo, `bootstrap-af376c0a….min.css`). O hash pode mudar entre máquinas e conforme os capítulos renderizados juntos, mesmo sem nenhuma alteração no tema.
- Quando o hash muda, o Quarto apaga o CSS anterior. Toda página que não foi renderizada de novo continua apontando para o arquivo apagado e aparece sem estilo, como se estivesse corrompida. Isso aconteceu com o P5C04 em novembro de 2026.
- Depois de renderizar o livro inteiro, todos os HTML de `docs/` devem ir para o repositório junto com o novo CSS. Não publique apenas parte deles.
- Depois de renderizar um único capítulo, confira se o HTML gerado usa o mesmo CSS das demais páginas.
- Antes de publicar, verifique se alguma página aponta para um CSS inexistente. A saída deve ser vazia:

```bash
for f in $(find docs -name '*.html'); do
  grep -o 'bootstrap-[a-f0-9]*\.min\.css' "$f" | sort -u | while read c; do
    [ -e "docs/site_libs/bootstrap/$c" ] || echo "$f -> $c"
  done
done
```

- Se houver página listada, renderize o livro inteiro ou ajuste a referência dessa página para o CSS existente, e informe os autores.

## Git e publicação

Todas as operações Git e ações no GitHub pertencem aos autores. Não execute `git init`, `git add`, `git commit`, `git push`, `git pull`, criação ou alteração de branches, configuração de remotos, GitHub Pages ou publicação. Quando solicitado, forneça apenas as instruções para que os autores realizem essas ações.

## Autoria e decisão

A inteligência artificial atua somente como apoio organizacional, editorial e técnico. A autoria e todas as decisões intelectuais, editoriais e de publicação permanecem com Alexandre Nicolella e José de Jesus Filho.
