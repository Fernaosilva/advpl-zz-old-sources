#INCLUDE "Totvs.ch"
/*
@param: 	Nil
@author: 	Vinícius Becher Pagung
@since: 	05/11/2015
@Uso: 		SIGAAGR - Originação de Grãos
*/

Function OGAjusSX6()
/*
---NÃO RETIRAR
*Necessário a inserção desse DUMMY para a versão TDS 11.3, e também para a consulta de funções no RPO. 
*/
Return NIL

/** {Protheus.doc} AjustaSX6
Função para compatibilizar o dicionario de parametros

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Function AjustaSX6()
Local cParFil	:= Space( FwSizeFilial() )

GravaSX6( cParFil, "MV_SIGAARM", "L", ""														, ""													, ""										, ".T." 		)
//GravaSX6( cParFil, "MV_ARM020A", "C", "Entidade padrao para controle de estoque proprio."		, "Primeiro 6 caracteres o codigo da entidade."			, "Ultimos 2 caracteres a loja da entidade.", "00000101" 	)

GravaSX6( cParFil, "MV_ARM200A", "C", "Numero de avisos permitido para chamada em filas" 		, "no controle de portaria."									, "" 				, "3" 		)	//"Numero de avisos permitido para chamada em filas"###"no controle de portaria."
GravaSX6( cParFil, "MV_ARM251A", "C", "Tipo de Movimentacao do Estoque para movimentacoes"		, "de producao."												, "" 				, "001"		)	//"Tipo de Movimentacao do Estoque para movimentacoes"###"de producao."
GravaSX6( cParFil, "MV_ARM251B", "C", "Tipo de Movimentacao do Estoque para movimentacoes"		, "de estorno de producao."									, "" 				, "100"		)	//"Tipo de Movimentacao do Estoque para movimentacoes"###"de estorno de producao."
GravaSX6( cParFil, "MV_ARM251C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, "" 				, ".T." 	)	//"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM251F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, "" 				, ".T."		)	 //"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM251I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "OGR010"	) 	//"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM252C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, "" 				, ".T."		) 	//"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM252F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, "" 				, ".T."		) 	//"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM252I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "OGR060"	) 	//"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM253C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, "" 				, ".T."		) 	//"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM253D", "L", "Verdadeiro se deve tornar obrigatorio informar o"		, "documento fiscal nos romaneios de entrada. Tipos:"	, "3 - 5 - 7 - 9"	, ".T."		) 	//"Verdadeiro se deve tornar obrigatorio informar o"###"documento fiscal nos romaneios de entrada. Tipos:" //"3 - 5 - 7 - 9"
GravaSX6( cParFil, "MV_ARM253F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, "" 				, ".T."		) 	//"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM253I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "OGR070"	)	//"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM254C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."		, "" , ".T."	) 	//"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM254F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, "" 				, ".T." 	)	 //"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM254I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "OGR030"	) 	//"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM255C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, ""				, ".T." 		) //"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM255D", "L", "Verdadeiro se deve tornar obrigatorio informar o"		, "documento fiscal nos romaneios de entrada. Tipos:"	, "3 - 5 - 7 - 9"	, ".T." 		) //"Verdadeiro se deve tornar obrigatorio informar o"###"documento fiscal nos romaneios de entrada. Tipos:" //"3 - 5 - 7 - 9"
GravaSX6( cParFil, "MV_ARM255F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, ""				, ".T." 		) //"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM255I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "OGR050" 	) //"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM334C", "L", "Ativa a geracao automatica de contratos entre filiais"	, ""															,""					, ".f." 		) //"Ativa a geracao automatica de contratos entre filiais"

GravaSX6( cParFil, "MV_ARM256C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, ""				, ".T." 		) //"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM256F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, ""				, ".T." 		) //"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM256I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "ARMR256" 	) //"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARM257C", "L", "Verdadeiro se deve bloquear romaneios acima do peso"		, "maximo do veiculo."										, ""				, ".T." 		) //"Verdadeiro se deve bloquear romaneios acima do peso"###"maximo do veiculo."
GravaSX6( cParFil, "MV_ARM257D", "L", "Verdadeiro se deve tornar obrigatorio informar o"		, "documento fiscal nos romaneios de entrada. Tipos:"	, "3 - 5 - 7 - 9"	, ".T." 		) //"Verdadeiro se deve tornar obrigatorio informar o"###"documento fiscal nos romaneios de entrada. Tipos:" //"3 - 5 - 7 - 9"
GravaSX6( cParFil, "MV_ARM257F", "L", "Verdadeiro se deve chamar a rotina de fechamento do"		, "romaneio após o mesmo atingir o status de calculado"	, ""				, ".T." 		) //"Verdadeiro se deve chamar a rotina de fechamento do"###"romaneio após o mesmo atingir o status de calculado"
GravaSX6( cParFil, "MV_ARM257I", "C", "Nome da rotina de impressao que sera chamada apos"		, "fechamento do romaneio. Se estiver vazio nao faz o"	, "chamado."		, "ARMR257" 	) //"Nome da rotina de impressao que sera chamada apos"###"fechamento do romaneio. Se estiver vazio nao faz o"###"chamado."

GravaSX6( cParFil, "MV_ARMRPCO", "L", "Verdadeiro se este for o servidor de pesagens off-"		, "line. Caso contrario nao executa rotinas de sincro-"	, "nismo RPC com o servidor on-line."		, ".F." 		) //"Verdadeiro se este for o servidor de pesagens off-"###"line. Caso contrario nao executa rotinas de sincro-"###"nismo RPC com o servidor on-line."
GravaSX6( cParFil, "MV_ARMRPCS", "C", "IP do servidor de pesagens on-line para o serviço"		, "de sincronismo RPC."										, ""				, "127.0.0.1"	) //"IP do servidor de pesagens on-line para o serviço"###"de sincronismo RPC."
GravaSX6( cParFil, "MV_ARMRPCP", "N", "Porta do servidor de pesagens on-line para serviço"		, "de sincronismo RPC."										, ""				, "1234" 		) //"Porta do servidor de pesagens on-line para serviço"###"de sincronismo RPC."
GravaSX6( cParFil, "MV_ARMRPCE", "C", "Empresa e filial em que este servidor off-line ira"		, "sincronizar pesagens no servidor on-line."				, "Formato de empresa e filial [9901]."	, "9901" 		) //"Empresa e filial em que este servidor off-line ira"###"sincronizar pesagens no servidor on-line."###"Formato de empresa e filial [9901]."

GravaSX6( cParFil, "MV_ARM700S", "L", "Habilita a gravacao automatica da simulacao da    "		, "negociacao na saida da simulacao."						, ""										, ".F." 		) //"Habilita a gravacao automatica da simulacao da    "###"negociacao na saida da simulacao."
GravaSX6( cParFil, "MV_ARM700C", "C", "Pergunta após a gravacao da simulacao se confirma "		, "a negociacao ?"											, ""										, "N" 			) //"Pergunta após a gravacao da simulacao se confirma "###"a negociacao ?"
GravaSX6( cParFil, "MV_ARM70TE", "C", "TES Padrao para a simulacao quando Entrada - Compra"		, "na rotina de negociacao."									, ""										, "100" 		) //"TES Padrao para a simulacao quando Entrada - Compra"###"na rotina de negociacao."
GravaSX6( cParFil, "MV_ARM70TS", "C", "TES Padrao para a simulacao quando Saida - Venda   "		, "na rotina de negociacao."									, ""										, "501" 		) //"TES Padrao para a simulacao quando Saida - Venda   "###"na rotina de negociacao."

GravaSX6( cParFil, "MV_ARMNFDG", "N", "Numero de caracteres para validacao do numero da NFS"	, "na rotina de Geração de Documento de Saida."			, ""										, "9" 			) //"Numero de caracteres para validacao do numero da NFS"###"na rotina de Geração de Documento de Saida."
GravaSX6( cParFil, "MV_ARM240A", "L", "Tipo do Documento para controle de poder de terceiro."	, "Se verdadeiro trata saida para beneficiamento e "		, "se falso trata saida normal"			, ".T." 		) //"Tipo do Documento para controle de poder de terceiro."###"Se verdadeiro trata saida para beneficiamento e "###"se falso trata saida normal"

GravaSX6( cParFil, "MV_ARM900A", "C", "CFOP" 															, "Separados por / 	Ex.: 111/222/333"						, ""										, "1501/2501" 	) //"CFOP'###'s do memorando de exportacao"###"Separados por / 	Ex.: 111/222/333"

GravaSX6( cParFil, "MV_ARM300A", "L", "Permite contratos de armazenagem para a mesma entidade.", ""															, ""										, ".T." 		) //"Permite contratos de armazenagem para a mesma entidade."
GravaSX6( cParFil, "MV_OGDECPS", "N", "Determina a quantidade de decimais no peso romaneios", ""													, ""										, "0"	) //"Permite contratos de armazenagem para a mesma entidade."
GravaSX6( cParFil, "MV_OGLQDSP", "C", "1 Nao Considera o vr. Ref.(Frete/Seguro/Otrs.Dsps"	, "do docto) na OP; 2 Considera o vr. Ref.(Frete/Seg"	, "uro/Otrs.Dsps do docto) na OP"	, "1"	)// Utilizado no processo de fixacao oga360 
GravaSX6( cParFil, "MV_OGNRWAR", "C", "Numero sequencial da Warrant"						, ""													, 									,	"0000000000" )		// Utilizado no processo de Reservas ao Confirmar Reserva do tipo warrant

GravaSX6( cParFil, "MV_AGRO001", "L", "Permite não gerar a previsão financeira contratos?"						, ""													, 									,	".F." )		// Previsão Financeira Contratos?

Return( Nil )

/** {Protheus.doc} GravaSX6
Função auxiliar que compara o parametro existente e comfirma com o usuario antes de gravar

@param: 	Nil
@author: 	Ricardo Tomasi
@since: 	08/06/2010
@Uso: 		SIGAARM - Originação de Grãos
*/
Static Function GravaSX6( cFilCod, cParam, cTipo, cDescri, cDescri1, cDescri2, cConteudo )
Local lYesNo  := .f.

/*==============================================================================*/
dbGoTop()
If dbSeek( cFilCod + cParam )
	If AllTrim( Upper( X6_CONTEUD) ) <> AllTrim( Upper( cConteudo ) )
		lYesNo := MsgYesNo( "O conteudo do parametro " + AllTrim( cParam ) + " atual é: ["+AllTrim( Upper( X6_CONTEUD) )+"]. Você deseja substituir por este: ["+AllTrim( Upper( cConteudo ) )+"]?" ) //"O conteudo do parametro "###" atual é: ["###"]. Você deseja substituir por este: ["
		If lYesNo
			RLock()
			X6_CONTEUD := cConteudo
			dbUnLock()
		EndIf
	EndIf
Else
	dbAppend()
	X6_FIL     := cFilCod
	X6_VAR     := cParam
	X6_TIPO    := cTipo
	X6_DESCRIC := PadR( cDescri , 50 )
	X6_DESC1   := PadR( cDescri1, 50 )
	X6_DESC2   := PadR( cDescri2, 50 )
	X6_CONTEUD := cConteudo
	X6_PROPRI  := "S"
	dbUnLock()
EndIf
/*==============================================================================*/

Return( Nil )