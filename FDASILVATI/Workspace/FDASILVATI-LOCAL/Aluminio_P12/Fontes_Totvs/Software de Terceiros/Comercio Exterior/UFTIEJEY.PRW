/*
Funcao      : UFTIEJEY
Objetivos   : Alterações dos campos de contas da tabela Contas (EC6)
Autores     : Gustavo Cunha
Data/Hora   : 19/12/2013 
Revisao     : Nenhuma
*/
*------------------------*
User Function UFTIEJEY(o)
*------------------------*
If FindFunction("AVUpdate01")
	oUpd           := AVUpdate01():New()
	oUpd:aChamados := { {EFF,{|o| UFTIEJEY(o)}} }
	oUpd:cTitulo   := "Alterações dos campos de contas da tabela Contas (EC6)"
	oUpd:cDescricao:= "Efetuado alteração nos campos Cta. Débito (EC6_CTA_DB), Cta. Crédito (EC6_CTA_CR), C. Estorno DB (EC6_CCREST) e C. Estorno CR (EC6_CDBEST) existentes na rotina Eventos Contábeis  (ECOA002) para que ambos tenham a mesma estrutura do campo Cta. Crédito (CT5_CREDIT) referente à tabela Lançamento Padrão (CT5), ou seja, ao pressionar F3 nos campos deve ser apresentada a consulta padrão CT1 - Plano de Contas."
	oUpd:Init(o)
Else
	MsgStop("Esse ambiente não está preparado para executar este update. Favor entrar em contato com o suporte Trade-Easy.")
EndIf

Return .T.

*--------------------------*
Static Function UFTIEJEY(o)
*--------------------------*

	o:TableStruct("SX3",{"X3_CAMPO"  , "X3_TAMANHO", "X3_VALID"					, "X3_F3"})
	o:TableData  ("SX3",{"EC6_CDBEST", 20		   , "Vazio() .Or. Ctb080Form()", "CT1"	 })
	o:TableData  ("SX3",{"EC6_CCREST", 20		   , "Vazio() .Or. Ctb080Form()", "CT1"	 })	
	o:TableData  ("SX3",{"EC6_CTA_CR", 20		   , "Vazio() .Or. Ctb080Form()", "CT1"	 })	
	o:TableData  ("SX3",{"EC6_CTA_DB", 20		   , "Vazio() .Or. Ctb080Form()", "CT1"	 })
	
Return Nil