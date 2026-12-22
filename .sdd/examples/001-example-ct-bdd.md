# Funcionalidade: [Nome da funcionalidade ou módulo]

> **Como** [papel/persona do usuário]  
> **Eu quero** [ação ou objetivo desejado]  
> **Para que** [benefício ou valor de negócio entregue]

## Contexto (Pré-condições globais)
* **Dado** que [pré-condição comum a todos os cenários desta funcionalidade]
* **E** [outra pré-condição compartilhada, se houver]

---

## Cenário 1: [Título claro e objetivo do fluxo feliz]
**Tags:** `@positivo` `@regressao`

* **Dado** que [estado inicial ou pré-condição específica]
* **E** [condição adicional]
* **Quando** [ação principal executada pelo usuário ou sistema]
* **E** [ação complementar, se necessário]
* **Então** [resultado esperado verificável]
* **E** [outro efeito colateral ou validação esperada]

---

## Cenário 1: [Título claro e objetivo do fluxo negativo]
**Tags:** `@negativo` `@regressao`

* **Dado** que [estado inicial ou pré-condição específica]
* **E** [condição adicional]
* **Quando** [ação principal executada pelo usuário ou sistema]
* **E** [ação complementar, se necessário]
* **Então** [resultado esperado verificável]
* **E** [outro efeito colateral ou validação esperada]

---

## Esquema do Cenário: [Título do cenário parametrizado]
**Tags:** `@dados`

* **Dado** que o usuário possui o perfil `<perfil>`
* **Quando** ele informa `<entrada>` no campo "[nome do campo]"
* **Então** o sistema deve exibir `<resultado_esperado>`

### Exemplos

| perfil | entrada | resultado_esperado |
| :--- | :--- | :--- |
| administrador | valor_valido | Operação concluída |
| comum | valor_invalido | Acesso não autorizado |