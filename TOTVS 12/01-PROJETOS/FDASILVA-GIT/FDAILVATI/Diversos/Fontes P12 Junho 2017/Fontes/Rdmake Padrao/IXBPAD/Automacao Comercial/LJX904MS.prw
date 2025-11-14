#Include 'Protheus.ch'

/*{Protheus.doc} LOJX904MS
Funções	e-commerce
@author	Alan Oliveira - Varejo
@version	P12.1.16
@since		23/06/17
@obs		Ponto de Entrada para messageria na integração CiaShop Protheus.
@sample LJX904MS()
Atualmente os erros catálogados são:
//01 - Cliente não encontrado;
//02 - CPF do pedido diferente do CPF do cadastro do cliente;
//03 - Documento inválido;
//04 - Transportadora não cadastrada;
//05 - Método de pagamento não cadastrado;
//06 - Produto não cadastrado;
//07 - TES não informada no cadastro do produto;
//08 - Vendedor (Promoter) não cadastrado
//09 - Forma de pagamento inválida
//10 - Problemas na geração do Pedido de Venda
//11 - Problemas na geração do Orçamento
//12 - Problemas na geração do Título de Contas a Receber
//13 - Problemas na geração do Título de Contas a Pagar da Taxa Administrativa
//15 - Problemas ao gerar reserva de produto
//17 - Problemas ao desfazer reserva pois pedido náo foi feito
//18 - Existe mais de um armazém vinculado a um item
//19 - Existe mais de uma filial vinculada a um Pedido
//21 - Armazém não cadastrado ERP 
//22 - Valor de venda do item Tributado pelo IPI inválido. Verifque configuração de IPI na TES do item.
//23 - "Método de Pagamento não homologado pelo Protheus "
//50 - Problema na condição de Pagamento, Campo não Cadastro no Sistema 'AE_ECCODIG'

Os códigos de erros foram implementados no LOJA901A de acordo com o retorno de erro no execauto, 
ou durante pré-validação da informações  
*/
User Function LJX904MS()

Local cAux := Paramixb[1] //Retorno do ExecAuto
Local aRet := {}

		//"Alerta de Impossibilidade de Cadastro de Clientes"
		aadd(aRet, {"01|02|03"	, "1   - Acessar o Módulo Controle de Loja no Protheus> Cadatros > Clientes;"} )
		aadd(aRet, {"01|02|03"	, "1.1 - Localizar o cadastro existente do Cliente "+cAux+" e preencher os campos obrigatórios(*) faltantes;"} )
		aadd(aRet, {"01|02|03"	, "2   - Acessar o Gerenciador CiaShop > Compradores > Gerenciar Compradores;"} )
		aadd(aRet, {"01|02|03"	, "2.1 - Localizar o Comprador "+cAux+" e verificar se as informações do cadastro estão corretas"+Char(13)+;
									  " 	  caso seja indetificado alguma informação incorreta, efetue à alteração;"})
		aadd(aRet, {"01|02|03"	, "2.2 - Verificar se o campo Processado do comprador está como sim, neste caso altere para não salve o cadastro e refaça a integração"+Char(13)+;
									  "      no Protheus;"})		
		aadd(aRet, {"01|02|03"	, "4	- Após a realização das manutenções acessar Acessar o Módulo Controle de Loja no Protheus> E-commerce > "+Char(13)+;
									  "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
											
		
		aadd(aRet, {"CLIE"		," 1   - Acessar o Gerenciador CiaShop > Minhas Vendas > Gerenciar Pedido;"} )
		aadd(aRet, {"CLIE"		, "1.1 - Localizar o Pedido "+cAux+" e verificar o cadastro do cliente;"} )
		
		
		//"Alerta de Impossibilidade de Cadastro de Transportadora"
		aadd(aRet, {"04"			, "1   - Acessar o Módulo Controle de Loja no Protheus> Cadatros > Transportadoras;"} )
		aadd(aRet, {"04"			, "1.1 - Cadastrar a transportador prenchendo todos os campos obrigatórios, observação não "+Char(13)+;
									  "		  esqueça de preencher o campo E-commerce com o código "+cAux+";"} )
		aadd(aRet, {"04"			, "1.2 - Caso a transportadora já esteja cadastrada preencha o campo E-commerce com o código"+cAux+" ;"} )
		aadd(aRet, {"04"			, "	2	- Após a realização das manutenções acessar Acessar o Módulo Controle de Loja > E-commerce > "+Char(13)+;
									  "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
		
		
		//"Alerta de Impossibilidade de Cadastro de Produto"
		aadd(aRet, {"06|07"		, "1   - Acessar o Módulo Controle de Loja no Protheus> Cadatros > Produto;"} )			
		aadd(aRet, {"06|07"		, "1.1 - Efetue o cadastro do Produto "+cAux+";"} )
		aadd(aRet, {"06|07"		, "2   - Acessar o Módulo Controle de Loja no Protheus> Cadatros > Complemento Produto;"} )
		aadd(aRet, {"06|07"		, "2.1 - Efetue o cadastro do Complemento do Produto "+cAux+"; "})
		aadd(aRet, {"06|07"		, "3   - Acessar o Módulo Controle de Loja no Protheus> Cadatros > Categoria x Produto;"} )
		aadd(aRet, {"06|07"		, "3.1 - Efetue o cadastro da categoria x Produto "+cAux+"; "})
		aadd(aRet, {"06|07"		, "4   - Acessar o Módulo Controle de Loja no Protheus> Cenário de Vendas > Tabelas de Preço;"} )
		aadd(aRet, {"06|07"		, "4.1 - Efetue o cadastro do produto "+cAux+" na tabela ativa; "})
		aadd(aRet, {"06|07"		, "5   - Acessar o Módulo Controle de Loja no Protheus> Gerência de Estoque > Saldos em estoque;"} )
		aadd(aRet, {"06|07"		, "5.1 - Verifique se o produto "+cAux+" possui estoque, senão inclua o saldo; "})
		aadd(aRet, {"06|07"		, "6   - Acessar o Módulo Controle de Loja no Protheus> E-commerce > Monitor Serv. Ciashop;"} )
		aadd(aRet, {"06|07"		, "6.1	- Verifique o produto "+cAux+" através do validador; "})
		aadd(aRet, {"06|07"		, "	7	- Após a realização das manutenções acessar Acessar o Módulo Controle de Loja > E-commerce > "+Char(13)+;
									  "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
		
		
		//"Alerta de Impossibilidade de Cadastro de Vendedor"
		aadd(aRet, {"08"			, "1   - Acessar o Módulo Controle de Loja no Protheus > Cadatros > Vendedores;"} )			
		aadd(aRet, {"08"			, "1.1 - Efetue o cadastro do Vendedor "+cAux+";"} )
		aadd(aRet, {"08"			, "2	- Após a realização das manutenções acessar Acessar o Módulo Controle de Loja > E-commerce > "+Char(13)+;
									  "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
		
		//"Alerta Problema no Método de pagamento"
		aadd(aRet, {"05|23|50","1   - Acessar o Módulo Controle de Loja no Protheus > Cadatros > Adm Financeira;"} )			
		aadd(aRet, {"05|23|50"   ,"1.1 - Preencha o campo e-Commer da Administradora com o código "+cAux+" ;"} )
		aadd(aRet, {"05|23|50","2   - Em alguns casos à condição de pagamento, pode não estar Homologada com a Totvs, sendo necessário entrar ,"+Char(13)+;
					 				  "	     em contato com o suporte, para identificar situações como essa acessar:"} )
		aadd(aRet, {"05|23|50","2.1 - Acessar o Módulo Controle de Loja > E-commerce > Monitor Serv. Ciashop > Posicionar no Serviço LOJA901A > Log"})
		aadd(aRet, {"05|23|50","2.2 - Localizar a data do último processamento, clicar em detalhes e localizar o número do pedido"})
		aadd(aRet, {"05|23|50","2.3 - Localiza a coluna Motivo Erro e Desc. Erro;"})
		aadd(aRet, {"05|23|50","		- Após a realização das manutenções acessar Acessar o Módulo Controle de Loja no Protheus > E-commerce > "+Char(13)+;
									  "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
									  
		aadd(aRet, {"09","1   - Acessar o Módulo Controle de Loja no Protheus > Cadatros > Adm Financeira;"} )			
		aadd(aRet, {"09","1.1 - Alterar a Adm Financeira "+caux+" preenchendo o campo Tipo "+Char(13)+;
						   "      com 'FI' - Para Boletos, 'CD' - Cartão de Credito ou 'CC' - Cartão de Débito;"} )
		aadd(aRet, {"09","2   - Em alguns casos à condição de pagamento, pode não estar Homologada com a Totvs, sendo necessário entrar ,"+Char(13)+;
					 	   "	     em contato com o suporte, para identificar situações como essa acessar:"} )
		aadd(aRet, {"09","2.1 - Acessar o Módulo Controle de Loja > E-commerce > Monitor Serv. Ciashop > Posicionar no Serviço LOJA901A > Log"})
		aadd(aRet, {"09","2.2 - Localizar a data do último processamento, clicar em detalhes e localizar o número do pedido"})
		aadd(aRet, {"09","2.3 - Localiza a coluna Motivo Erro e Desc. Erro;"})
		aadd(aRet, {"09"," 	 - Após a realização das manutenções acessar Acessar o Módulo Controle de Loja no Protheus > E-commerce > "+Char(13)+;
						   "      Monitor Serv. Ciashop >  Selecionar a Rotina de Pedidos > Executar;"})
									  
		
		
Return aRet