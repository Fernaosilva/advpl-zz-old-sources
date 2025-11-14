#INCLUDE "DMEBA.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DMEBA     ºAutor  ³Mary C. Hergert     º Data ³ 16/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera as informacoes necessarias a geracao do meio magnetico º±±
±±º          ³da Declaracao de Movimento Economico de Microempresa        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SigaFis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DMEBA(dDtInicial,dDtFinal)                     

	Local aTRBs	:= DMEBATemp()

	If DMEBAWiz()	   
		DMEBAProc(dDtInicial,dDtFinal,aTRBs)
	Endif

Return aTRBs

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DMEBAWiz    ºAutor  ³Mary C. Hergert     º Data ³ 16/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a wizard com as perguntas necessarias                   º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DMEBA                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DMEBAWiz()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Declaracao das variaveis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aTxtPre 		:= {}
	Local aPaineis 		:= {}
	Local aYesNo		:= {STR0013,STR0014} // Sim, Não
	
	Local cTitObj1		:= ""                
	Local cTitObj2		:= ""
	Local cMask			:= Replicate("X",245)
	
	Local nPos			:= 0
	
	Local lRet			:= 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta wizard com as perguntas necessarias³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aTxtPre,STR0001) //"DME - BA"
	aAdd(aTxtPre,STR0002) //"Atenção"
	aAdd(aTxtPre,STR0003) //"Preencha corretamente as informações solicitadas."
	aAdd(aTxtPre,STR0004+STR0005+STR0006)	//"Esta rotina ira gerar as informacoes referentes a DME-BA: "
											//"Declaracao de Movimento Economico de Microempresa "
											//"e Empresa de Pequeno Porte - Bahia"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 1 - Informacoes da Empresa    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0008) //"Informacoes sobre a empresa: "
	aAdd(aPaineis[nPos],{})
	//
	cTitObj1 :=	STR0009 //"CPF do Reponsável: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,Replicate("X",11),1,,,,11})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0010 //"Nome do Responsável: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,Replicate("X",35),1,,,,35})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0011 //"Telefone para Contato: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})            
	aAdd(aPaineis[nPos][3],{2,,Replicate("X",16),1,,,,16})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0016 //"Código da Inspetoria: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,Replicate("X",2),1,,,,2})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 2 - Informacoes da Declaracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0071) //"Informacoes sobre a declaracao: "
	aAdd(aPaineis[nPos],{})

	cTitObj1 :=	STR0012 //"Declaração Retificadora? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,}) 
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0015 //"Declaração de Baixa da Empresa? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0017 //"Data de Encerramento do Balanço: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,"@d",3,,,,8})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0018 //"Houve mudança na condição da Empresa? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,}) 
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0019 //"Possui código de atividade de transporte? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0020 //"Possui Regime de Escrituração Centralizada? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,}) 
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0021 //"Houve mudança de município? "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{3,,,1,,aYesNo,,3})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 3 - Configuracoes das Saidas  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0022) //"CFOPs para Movimentações de Saídas"
	aAdd(aPaineis[nPos],{})

	cTitObj1 :=	STR0023 //"Vendas de Mercadorias: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0024 //"Transferências de Mercadorias dentro do Estado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0025 //"Prestações de Serviços: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0026 //"Outras Receitas: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
   	cTitObj1 :=	STR0027 //"Transferâncias de Mercadorias para Outros Estados: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})	
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
   	cTitObj1 :=	STR0072 //"Devoluções de Venda: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})	
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 4 - Configuracoes das Entradas  |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0028) //"CFOPs para Movimentações de Entradas"
	aAdd(aPaineis[nPos],{})

	cTitObj1 :=	STR0029 //"Compras de Mercadorias do Estado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0030 //"Transferências dentro do Estado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0031 //"Compras de Mercadorias de outros Estados: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
   	cTitObj1 :=	STR0032 //"Transferâncias de Outros Estados: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})	
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0033 //"Compras de Mercadorias do Exterior: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //                    
   	cTitObj1 :=	STR0034 //"Aquisição de Serviços: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //                                          
   	cTitObj1 :=	STR0035 //"Outras Despesas: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
   	cTitObj1 :=	STR0073 //"Devoluções de Compra do Estado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
   	cTitObj1 :=	STR0074 //"Devoluções de Compra de Outros Estados: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
   	cTitObj1 :=	STR0075 //"Devoluções de Compra do Exterior: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 5 - Movimentação do Ativo / Uso e Consumo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0036) //"CFOPs para Movimentações com Ativo/Uso e Consumo"
	aAdd(aPaineis[nPos],{})

	cTitObj1 :=	STR0037 //"Venda do Ativo Imobilizado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0038 //"Devoluções de Venda do Ativo Imobilizado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0039 //"Venda de Material de Uso/Consumo: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0040 //"Devoluções de Venda de Material de Uso/Consumo: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	                               
	cTitObj1 :=	STR0041 //"Aquisições de Ativo Imobilizado: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	
	cTitObj1 :=	STR0042 //"Aquisições de Material de Uso/Consumo: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,cMask,1,,,,245})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 6 - Saldos em Caixa                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0043) //"Saldos de Movimentações em Caixa"
	aAdd(aPaineis[nPos],{})

	cTitObj1 :=	STR0044 //"Data Inicial do Exercício: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,"@d",3,,,,8})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0045 //"Saldo no Início do Exercício: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,"@E 999999999.99",2,2,,,12})	
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0046 //"Data Final do Exercício: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,"@d",3,,,,8})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //
	cTitObj1 :=	STR0047 //"Saldo no Final do Exercício: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{2,,"@E 999999999.99",2,2,,,12})	
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
    //

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Painel 7 - Numero de Funcionarios    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aPaineis,{})
	nPos :=	Len(aPaineis)
	aAdd(aPaineis[nPos],STR0007) //"Assistente de parametrização" 
	aAdd(aPaineis[nPos],STR0058) //"Numero de Funcionarios: "
	aAdd(aPaineis[nPos],{})
	//
	cTitObj1 :=	STR0059 //"Janeiro: "
	cTitObj2 :=	STR0060 //"Fevereiro: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0061 //"Março: "
	cTitObj2 :=	STR0062 //"Abril: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,}) 
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0063//"Maio: "
	cTitObj2 :=	STR0064 //"Junho: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0065 //"Julho: "
	cTitObj2 :=	STR0066 //"Agosto: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0067 //"Setembro: "
	cTitObj2 :=	STR0068 //"Outubro: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//
	cTitObj1 :=	STR0069 //"Novembro: "
	cTitObj2 :=	STR0070 //"Dezembro: "
	aAdd(aPaineis[nPos][3],{1,cTitObj1,,,,,,})
	aAdd(aPaineis[nPos][3],{1,cTitObj2,,,,,,}) 
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{2,,"9999999",2,0,,,7})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	aAdd(aPaineis[nPos][3],{0,"",,,,,,})
	//

	lRet :=	xMagWizard(aTxtPre,aPaineis,"DMEBA")
	
Return(lRet)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DMEBAProc   ºAutor  ³Mary C. Hergert     º Data ³ 16/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa os movimentos                                        º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DMEBA                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DMEBAProc(dDtInicial,dDtFinal)

	Local aWizard		:= {}
	
	Local lRet			:= !xMagLeWiz("DMEBA",@aWizard,.T.)
	
    Local cCPF			:= Alltrim(aWizard[01][01])
    Local cResponsa		:= Alltrim(aWizard[01][02])
    Local cFone			:= Alltrim(aWizard[01][03])
    Local cInsp			:= Alltrim(aWizard[01][04])
    
    Local cRetifica		:= SubStr(Alltrim(aWizard[02][01]),1,1)
    Local cBaixa		:= SubStr(Alltrim(aWizard[02][02]),1,1)
    Local cBalanco		:= SubStr(Alltrim(aWizard[02][03]),7,2) + SubStr(Alltrim(aWizard[02][03]),5,2) + SubStr(Alltrim(aWizard[02][03]),1,4)
    Local cCondicao		:= SubStr(Alltrim(aWizard[02][04]),1,1)
    Local cTransp		:= SubStr(Alltrim(aWizard[02][05]),1,1)
    Local cEspecial		:= SubStr(Alltrim(aWizard[02][06]),1,1)
    Local cMudanca		:= SubStr(Alltrim(aWizard[02][07]),1,1)
    
    Local cVendas		:= Alltrim(aWizard[03][01])
    Local cTrSaiEst		:= Alltrim(aWizard[03][02])
    Local cPrestacao	:= Alltrim(aWizard[03][03])
    Local cOutrRec		:= Alltrim(aWizard[03][04])
    Local cTrSaiOut		:= Alltrim(aWizard[03][05])
    Local cDevVend 		:= Alltrim(aWizard[03][06])

    Local cComprEst		:= Alltrim(aWizard[04][01])
    Local cTrEntEst		:= Alltrim(aWizard[04][02])
    Local cCompOut		:= Alltrim(aWizard[04][03])
    Local cTrEntOut		:= Alltrim(aWizard[04][04])
    Local cCompExt		:= Alltrim(aWizard[04][05])
    Local cAquisServ	:= Alltrim(aWizard[04][06])
    Local cOutrDesp		:= Alltrim(aWizard[04][07])
    Local cDevCEst		:= Alltrim(aWizard[04][08])
    Local cDevCOut		:= Alltrim(aWizard[04][09])
    Local cDevCExt		:= Alltrim(aWizard[04][10])    

    Local cVendAtivo	:= Alltrim(aWizard[05][01])
    Local cDevAtivo		:= Alltrim(aWizard[05][02])
    Local cVendUso		:= Alltrim(aWizard[05][03])
    Local cDevUso		:= Alltrim(aWizard[05][04])
    Local cAquisAtivo	:= Alltrim(aWizard[05][05])
    Local cAquisUso		:= Alltrim(aWizard[05][06])

    Local cExInic		:= SubStr(Alltrim(aWizard[06][01]),7,2) + SubStr(Alltrim(aWizard[06][01]),5,2) + SubStr(Alltrim(aWizard[06][01]),1,4)
    Local nSaldoInic	:= Val(Alltrim(aWizard[06][02]))
    Local cExFin		:= SubStr(Alltrim(aWizard[06][03]),7,2) + SubStr(Alltrim(aWizard[06][03]),5,2) + SubStr(Alltrim(aWizard[06][03]),1,4)
    Local nSaldoFin		:= Val(Alltrim(aWizard[06][04]))
    
    Local aFun  		:= {}
    
	Local cMunA1		:= GetNewPar("MV_DMEBAA1","")
	Local cMunA2		:= GetNewPar("MV_DMEBAA2","")
	Local cMunic		:= ""
	Local cMunEmp		:= SM0->M0_CODMUN
	Local cMunPar		:= GetNewPar("MV_DMEBAMN","")
	Local cAliasSF3		:= "SF3"
	Local cAliasSB9		:= "SB9"	
	Local cAliasSF6		:= "SF6"
	Local cMensagem		:= "" 
	Local cTitulo		:= ""
	Local cHelp			:= ""

	Local nMunA1		:= Iif(!Empty(cMunA1),SA1->(FieldPos((cMunA1))),0)
	Local nMunA2		:= Iif(!Empty(cMunA2),SA2->(FieldPos((cMunA2))),0)
	Local nValPago		:= 0              
	Local nI			:= 0
	Local nSaiTotMun 	:= 0
	Local nSaiTotOut	:= 0
	Local nEntTotMun	:= 0
	Local nEntTotOut	:= 0	
	Local nValor		:= 0

	#IFDEF TOP
		Local nX			:= 0     
		Local aStruSF3	:= {}                                       
		Local aStruSB9	:= {} 
		Local aStruSF6	:= {}
		Local lQuery	:= .F.
	#ELSE
		Local cChave	:= ""
	#ENDIF

	If lRet
		Return
	Endif            
	
    aAdd(aFun,Val(Alltrim(aWizard[07][01])))
    aAdd(aFun,Val(Alltrim(aWizard[07][02])))
    aAdd(aFun,Val(Alltrim(aWizard[07][03])))
    aAdd(aFun,Val(Alltrim(aWizard[07][04])))
    aAdd(aFun,Val(Alltrim(aWizard[07][05])))
    aAdd(aFun,Val(Alltrim(aWizard[07][06])))
    aAdd(aFun,Val(Alltrim(aWizard[07][07])))
    aAdd(aFun,Val(Alltrim(aWizard[07][08])))
    aAdd(aFun,Val(Alltrim(aWizard[07][09])))
    aAdd(aFun,Val(Alltrim(aWizard[07][10])))
    aAdd(aFun,Val(Alltrim(aWizard[07][11])))
    aAdd(aFun,Val(Alltrim(aWizard[07][12])))

	If Empty(cMunA1) .Or. nMunA1 == 0
		cTitulo		:= STR0048 //"Parâmetro não existe"
		cMensagem	:= STR0049 //"O parâmetro MV_DMEBAA1 n]ao está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   += STR0050 //"Para que a rotina continue corretamente, "
		cMensagem	+= STR0051 //"será necessário respeitar a solução proposta abaixo."
		cHelp		:= STR0052 //"Incluir o parâmetro MV_DMEBAA1 na tabela SX6 com a seguinte estrutura: "
		cHelp		+= STR0053 //"<campo da tabela SA1 que indica o código da município>"
		cHelp		+= STR0054 //" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif

	If Empty(cMunA2) .Or. nMunA2 == 0
		cTitulo		:= STR0048 //"Parâmetro não existe"
		cMensagem	:= STR0055 //"O parâmetro MV_DMEBAA2 n]ao está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   += STR0050 //"Para que a rotina continue corretamente, "
		cMensagem	+= STR0051 //"será necessário respeitar a solução proposta abaixo."
		cHelp		:= STR0056 //"Incluir o parâmetro MV_DMEBAA2 na tabela SX6 com a seguinte estrutura: "
		cHelp		+= STR0057 //"<campo da tabela SA2 que indica o código da município>"
		cHelp		+= STR0054 //" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif

	If Empty(cMunEmp) .And. Empty(cMunPar)
		cTitulo		:= STR0076 //"Parâmetro/Campo Inconsistente"
		cMensagem	:= STR0077 //"Para determinar o código do município do contribuinte, é necessário que o "
		cMensagem   += STR0078 //"campo M0_CODMUN esteja preenchido ou exista o parâmetro MV_DMEBAMN com "
		cMensagem	+= STR0079 //"conteúdo válido. Para solucionar o problema, sera necessario respeitar a solução abaixo:"
		cHelp		:= STR0080 //"Preencha o campo M0_CODMUN ou crie o parâmetro MV_DMEBAMN na tabela SX6 com a estrutura: "
		cHelp		+= STR0081 //"<código do municipio onde está localizado o contribuinte>"
		cHelp		+= STR0054 //" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif
	
	If ! Empty(cMunPar)
		cMunEmp := cMunPar
	Endif

	cMunic := StrZero(Val(cMunEmp),5)
	
	RecLock("R00",.T.)              
	R00->TIPO 		:= "00"
	R00->IDENT		:= "DME"
	R00->MEIO		:= "O"
	R00->CPF		:= cCPF
	R00->RESPONSA	:= cResponsa
	R00->TEL		:= cFone
	R00->ANO		:= "2003"
	MsUnlock()     
	
	RecLock("R01",.T.)
	R01->TIPO  		:= "01"
	R01->ANO		:= Year(dDtInicial)
	R01->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
	R01->RETIFICA	:= cRetifica
	R01->BAIXA		:= cBaixa
	R01->RAZAO		:= SM0->M0_NOMECOM
	R01->MUNIC		:= StrZero(Val(cMunic),5)
	R01->INSP		:= Val(cInsp)
	R01->BALANCO	:= cBalanco
	R01->CONDICAO	:= cCondicao
	R01->ESTINI		:= 0
	R01->ESTFIN		:= 0
	R01->ICMSREC	:= 0
	If cTransp == "S" .Or. cEspecial == "S" .Or. cMudanca == "S"
		R01->TRANSP	:= "S"
	Else                  
		R01->TRANSP	:= "N"
	Endif
	MsUnLock()
	
	RecLock("R02",.T.)
	R02->TIPO  		:= "02"
	R02->ANO		:= Year(dDtInicial)
	R02->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
	R02->VENDAS		:= 0
	R02->TRANSFEST	:= 0
	R02->SERVICO	:= 0
	R02->RECEITA	:= 0
	R02->TRANSFOUT	:= 0
	R02->CNAE		:= SM0->M0_CNAE
    MsUnLock()
    
    RecLock("R03",.T.)
	R03->TIPO  		:= "03"
	R03->ANO		:= Year(dDtInicial)
	R03->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
	R03->COMPRAEST	:= 0
	R03->TRANSFEST	:= 0
	R03->COMPRAOUT	:= 0
	R03->TRANSFOUT	:= 0
	R03->COMPRAEXT	:= 0
	R03->SERVICO	:= 0
	R03->DESPESAS	:= 0
    MsUnLock()
     
    RecLock("R04",.T.)
	R04->TIPO  		:= "04"
	R04->ANO		:= Year(dDtInicial)
	R04->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
	R04->VENDATIVO	:= 0
	R04->VENDUSO	:= 0
	R04->COMPATIVO	:= 0
	R04->COMPUSO	:= 0
	R04->INIEXERC	:= cExInic
	R04->SALDOINI	:= nSaldoInic
	R04->FINEXERC	:= cExFin
	R04->SALDOFIN	:= nSaldoFin
	MsUnLock()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento dos documentos Fiscais                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF3")
	dbSetOrder(1)
	ProcRegua(LastRec())
	#IFDEF TOP
	    If TcSrvType()<>"AS/400"
	    	lQuery	  := .T.       
	    	cAliasSF3 := "SF3_DMEBA"	
			aStruSF3  := SF3->(dbStruct())
			cQuery := "SELECT * "
			cQuery += "FROM " + RetSqlName("SF3") + " "
			cQuery += "WHERE F3_FILIAL='" + xFilial("SF3") + "' AND "
			cQuery += "F3_ENTRADA >= '" + Dtos(dDtInicial) + "' AND "
			cQuery += "F3_ENTRADA <= '" + Dtos(dDtFinal) + "' AND "                
			cQuery += "F3_TIPO <> 'S' AND "
			cQuery += "F3_DTCANC = '" + Space(Len(Dtos(SF3->F3_DTCANC))) + "' AND "
			cQuery += "F3_OBSERV NOT LIKE '%CANCELAD%' AND D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "+SqlOrder(SF3->(IndexKey()))
		
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF3)
		
			For nX := 1 To len(aStruSF3)
				If aStruSF3[nX][2] <> "C" .And. FieldPos(aStruSF3[nX][1])<>0
					TcSetField(cAliasSF3,aStruSF3[nX][1],aStruSF3[nX][2],aStruSF3[nX][3],aStruSF3[nX][4])
				EndIf
			Next nX
			dbSelectArea(cAliasSF3)	
		Else
	#ENDIF
		    cIndex    := CriaTrab(NIL,.F.)
		    cCondicao := 'F3_FILIAL == "' + xFilial("SF3") + '" .And. '
		   	cCondicao += 'DTOS(F3_ENTRADA) >= "' + DTOS(dDtInicial) + '" '
		   	cCondicao += '.And. DTOS(F3_ENTRADA) <= "' + DTOS(dDtFinal) + '"'
		    IndRegua(cAliasSF3,cIndex,SF3->(IndexKey()),,cCondicao)
		    nIndex := RetIndex("SF3")
			#IFNDEF TOP
				dbSetIndex(cIndex+OrdBagExt())
				dbSelectArea("SF3")
			    dbSetOrder(nIndex+1)
			#ENDIF    
		    dbSelectArea(cAliasSF3)
		    ProcRegua(LastRec())
	    	dbGoTop()
	#IFDEF TOP
		Endif                                           
	#ENDIF       
	                                                            
	Do While !(cAliasSF3)->(Eof())

		If ! lQuery
			If ! Empty (SF3->F3_DTCANC) .Or. "CANCELAD" $ SF3->F3_OBSERV
			    (cAliasSF3)->(dbSkip())
			    Loop
        	Endif
		Endif                            
		
		nSaiTotMun 	:= 0
		nSaiTotOut	:= 0
		nEntTotMun	:= 0
		nEntTotOut	:= 0	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Cliente/Fornecedor³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cMunic	:= StrZero(Val(cMunEmp),5)
		If SubStr((cAliasSF3)->F3_CFO,1,1) >= "5"
			If (cAliasSF3)->F3_TIPO$"DB"
				If ! SA2->(dbSeek(xFilial("SA2")+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
					(cAliasSF3)->(dbSkip())
					Loop
				Else
					If nMunA2 > 0 .And. SubStr((cAliasSF3)->F3_CFO,1,1) == "5"
						cMunic := StrZero(Val(SA2->(FieldGet(nMunA2))),5)
					Endif
				Endif 
			Else
				If ! SA1->(dbSeek(xFilial("SA1")+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
					(cAliasSF3)->(dbSkip())
					Loop				
				Else
					If nMunA1 > 0 .And. SubStr((cAliasSF3)->F3_CFO,1,1) == "5"
						cMunic := StrZero(Val(SA1->(FieldGet(nMunA1))),5)
					Endif
				Endif
			Endif                 
		Else
			If (cAliasSF3)->F3_TIPO$"DB"
				If ! SA1->(dbSeek(xFilial("SA1")+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
					(cAliasSF3)->(dbSkip())
					Loop				
				Else
					If nMunA1 > 0 .And. SubStr((cAliasSF3)->F3_CFO,1,1) == "1"
						cMunic := StrZero(Val(SA1->(FieldGet(nMunA1))),5)
					Endif
				Endif
			Else
				If ! SA2->(dbSeek(xFilial("SA2")+(cAliasSF3)->F3_CLIEFOR+(cAliasSF3)->F3_LOJA))
					(cAliasSF3)->(dbSkip())
					Loop
				Else
					If nMunA2 > 0  .And. SubStr((cAliasSF3)->F3_CFO,1,1) == "1"
						cMunic := StrZero(Val(SA2->(FieldGet(nMunA2))),5)
					Endif
				Endif 
			Endif   		
		Endif	        
		
		R02->(dbGoTop())
		RecLock("R02",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Recursos de Vendas de Mercadorias³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cVendas
			R02->VENDAS	+= (cAliasSF3)->F3_VALCONT
			If SubStr(AllTrim((cAliasSF3)->F3_CFO),1,1) == "5"
				nSaiTotMun 	+= (cAliasSF3)->F3_VALCONT
			Else
				nSaiTotOut	+= (cAliasSF3)->F3_VALCONT
		    Endif
		Endif
		If AllTrim((cAliasSF3)->F3_CFO) $ cDevVend
			R02->VENDAS	-= (cAliasSF3)->F3_VALCONT
			If SubStr(AllTrim((cAliasSF3)->F3_CFO),1,1) == "1"
				nSaiTotMun 	-= (cAliasSF3)->F3_VALCONT
			Else
				nSaiTotOut	-= (cAliasSF3)->F3_VALCONT
		    Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Recursos Transferencias de Mercadorias do Proprio Estado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cTrSaiEst
			R02->TRANSFEST	+= (cAliasSF3)->F3_VALCONT
			nSaiTotMun += (cAliasSF3)->F3_VALCONT
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Recurdos Prestações de Serviços³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		If AllTrim((cAliasSF3)->F3_CFO) $ cPrestacao
			R02->SERVICO	+= (cAliasSF3)->F3_VALCONT
			If SubStr(AllTrim((cAliasSF3)->F3_CFO),1,1) == "5"
				nSaiTotMun 	+= (cAliasSF3)->F3_VALCONT
			Else
				nSaiTotOut	+= (cAliasSF3)->F3_VALCONT
		    Endif
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Recursos de Outras Receitas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       
		If AllTrim((cAliasSF3)->F3_CFO) $ cOutrRec
			R02->RECEITA	+= (cAliasSF3)->F3_VALCONT
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Recursos de Transferencias de Mercadorias de Outras Unidades de Federacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cTrSaiOut
			R02->TRANSFOUT	+= (cAliasSF3)->F3_VALCONT
			nSaiTotOut	+= (cAliasSF3)->F3_VALCONT
		Endif
			
		MsUnLock()
		
		R03->(dbGoTop())
		RecLock("R03",.F.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Compras de Mercadorias do Proprio Estado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cComprEst
			R03->COMPRAEST	+= (cAliasSF3)->F3_VALCONT  
			nEntTotMun += (cAliasSF3)->F3_VALCONT  
		Endif
		If AllTrim((cAliasSF3)->F3_CFO) $ cDevCEst
			R03->COMPRAEST	-= (cAliasSF3)->F3_VALCONT  
			nEntTotMun -= (cAliasSF3)->F3_VALCONT  
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Transferencias de Mercadorias do Proprio Estado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cTrEntEst
			R03->TRANSFEST	+= (cAliasSF3)->F3_VALCONT
			nEntTotMun += (cAliasSF3)->F3_VALCONT  
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Compras de Mercadorias de Outras Unidades de Federacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cCompOut
			R03->COMPRAOUT	+= (cAliasSF3)->F3_VALCONT
			nEntTotOut += (cAliasSF3)->F3_VALCONT  
		Endif
		If AllTrim((cAliasSF3)->F3_CFO) $ cDevCOut
			R03->COMPRAOUT	-= (cAliasSF3)->F3_VALCONT
			nEntTotOut -= (cAliasSF3)->F3_VALCONT  
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Transferencias de Mercadorias de Outras Unidades de Federacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cTrEntOut
			R03->TRANSFOUT	+= (cAliasSF3)->F3_VALCONT
			nEntTotOut += (cAliasSF3)->F3_VALCONT  
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Compras de Mercadorias do Exterior³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cCompExt
			R03->COMPRAEXT	+= (cAliasSF3)->F3_VALCONT
			nEntTotOut += (cAliasSF3)->F3_VALCONT  			
	    Endif     
		If AllTrim((cAliasSF3)->F3_CFO) $ cDevCExt
			R03->COMPRAEXT	-= (cAliasSF3)->F3_VALCONT
			nEntTotOut -= (cAliasSF3)->F3_VALCONT  
	    Endif     

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Aquisicoes de Servicos³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cAquisServ
			R03->SERVICO	+= (cAliasSF3)->F3_VALCONT
			If SubStr(AllTrim((cAliasSF3)->F3_CFO),1,1) == "1"
				nEntTotMun += (cAliasSF3)->F3_VALCONT  			
			Else          
				nEntTotOut += (cAliasSF3)->F3_VALCONT  			
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor Aplicacoes de Outras Despesas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cOutrDesp
	   		R03->DESPESAS	+= (cAliasSF3)->F3_VALCONT
		Endif
        
		MsUnLock()

		R04->(dbGoTop())
		RecLock("R04",.F.)   

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor de Recursos de Venda de Ativo Imobilizado³
		//³* Abatido das Devolucoes                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cVendAtivo
			R04->VENDATIVO	+= (cAliasSF3)->F3_VALCONT
		Endif
		If AllTrim((cAliasSF3)->F3_CFO) $ cDevAtivo
			R04->VENDATIVO	-= (cAliasSF3)->F3_VALCONT
		Endif                                         
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor de Recursos de Venda de Material de Uso e Consumo³
		//³* Abatido das Devolucoes                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cVendUso		
			R04->VENDUSO	+= (cAliasSF3)->F3_VALCONT
        Endif
        If AllTrim((cAliasSF3)->F3_CFO) $ cDevUso
        	R04->VENDUSO	-= (cAliasSF3)->F3_VALCONT		
        Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor de Aquisicoes do Ativo Imobilizado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cAquisAtivo		
			R04->COMPATIVO	+= (cAliasSF3)->F3_VALCONT
	    Endif
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valor de Aquisicoes de Material de Uso e Consumo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AllTrim((cAliasSF3)->F3_CFO) $ cAquisUso
			R04->COMPUSO	+= (cAliasSF3)->F3_VALCONT
        Endif

        nValor := 0              
        If AllTrim((cAliasSF3)->F3_CFO) $ cDevCEst .Or. ;
       		AllTrim((cAliasSF3)->F3_CFO) $ cDevCOut .Or. ;
			AllTrim((cAliasSF3)->F3_CFO) $ cDevCExt .Or. ;
			AllTrim((cAliasSF3)->F3_CFO) $ cDevVend
			If SubStr((cAliasSF3)->F3_CFO,1,1) $ "123"
				cES	:= "S"
				nValor := nSaiTotMun + nSaiTotOut
			Else
				cES := "E"
				nValor := nEntTotMun + nEntTotOut
	        Endif
	   	Else
			If SubStr((cAliasSF3)->F3_CFO,1,1) $ "123"
				cES := "E"
				nValor := nEntTotMun + nEntTotOut
			Else
				cES	:= "S"
				nValor := nSaiTotMun + nSaiTotOut
	        Endif
	   	Endif
	
        If nValor <> 0
	    	R30->(dbSetOrder(1))
			If ! R30->(dbSeek(cMunic+cES))
				RecLock("R30",.T.)
				R30->TIPO	:= Iif(cES=="E","30","31")
				R30->ANO	:= Year(dDtInicial)
				R30->IE		:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
				R30->ES		:= cES
				R30->MUNIC	:= cMunic             
				R30->VALOR	:= nValor
				MsUnLock()
			Else                  
				RecLock("R30",.F.)	
				R30->VALOR	+= nValor
				MsUnLock()
			Endif
		Endif
			
		(cAliasSF3)->(dbSkip())

	Enddo                  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculando recolhimentos de ICMS por mes³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    lQuery := .F.
	dbSelectArea("SF6")
	SF6->(dbSetOrder(1))
	#IFDEF TOP
	    If TcSrvType()<>"AS/400"
			aStruSF6  := SF6->(dbStruct())
			cAliasSF6 := "SF6_DMEBA"
			lQuery    := .T.
	
 			cQuery := "SELECT * "
			cQuery += "FROM "+RetSqlName("SF6")+" SF6 "
			cQuery += "WHERE SF6.F6_FILIAL='"+xFilial("SF6")+"' AND "
			cQuery += "SF6.F6_ANOREF = " + StrZero(Year(dDtInicial),4) + " AND "
			cQuery += "SF6.F6_TIPOIMP = '1' AND "			
			cQuery += "SF6.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SF6->(IndexKey()))
	
			cQuery := ChangeQuery(cQuery)
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSF6)
	
			For nX := 1 To Len(aStruSF6)
				If aStruSF6[nX][2] <> "C"
					TcSetField(cAliasSF6,aStruSF6[nX][1],aStruSF6[nX][2],aStruSF6[nX][3],aStruSF6[nX][4])
				EndIf
			Next nX
		Else
	#ENDIF   
			dbSelectArea("SF6")
		    cIndex    	:= CriaTrab(NIL,.F.)
		    cCondicao 	:= 'F6_FILIAL == "' + xFilial("SF6") + '" .And. '
		   	cCondicao 	+= 'F6_ANOREF == ' + StrZero(Year(dDtInicial),4) + ' .And. '
		   	cCondicao 	+= 'F6_TIPOIMP == "1"'
		   	cChave		:= 'StrZero(F6_MESREF,2)'
		    IndRegua(cAliasSF6,cIndex,cChave,,cCondicao)
			nIndex	:=	RetIndex("SF6")
			#IFNDEF TOP
				dbSetIndex(cIndex+OrdBagExt())
				dbSelectArea("SF6")					
				dbSetOrder(nIndex+1)
			#ENDIF
	#IFDEF TOP
		Endif    
	#ENDIF

	(cAliasSF6)->(dbGoTop())
	Do While !((cAliasSF6)->(Eof()))
		R05->(dbSetOrder(1))      
		If !R05->(dbSeek(StrZero((cAliasSF6)->F6_MESREF,2)))
			RecLock("R05",.T.)
			R05->TIPO		:= "05"
			R05->ANO		:= Year(dDtInicial)
			R05->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
			R05->MES		:= StrZero((cAliasSF6)->F6_MESREF,2)
			R05->PAGTO		:= (cAliasSF6)->F6_DTVENC
			R05->VALPAGO	:= (cAliasSF6)->F6_VALOR
			R05->EMPREGADOS	:= aFun[(cAliasSF6)->F6_MESREF]
			MsUnLock()
		Else
			RecLock("R05",.F.)                      
			R05->VALPAGO	+= (cAliasSF6)->F6_VALOR
			MsUnLock()
		Endif
		nValPago += (cAliasSF6)->F6_VALOR
		(cAliasSF6)->(dbSkip())	
    Enddo  
    
    For nI := 1 to 12
		R05->(dbSetOrder(1))      
		If !R05->(dbSeek(StrZero(nI,2)))
			RecLock("R05",.T.)
			R05->TIPO		:= "05"
			R05->ANO		:= Year(dDtInicial)
			R05->IE			:= Val(Left(aRetDig(SM0->M0_INSC,.F.),8))
			R05->MES		:= StrZero(nI,2)
			R05->EMPREGADOS	:= aFun[nI]
			MsUnLock()
    	Endif
    Next

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula Estoques Iniciais e Finais³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
    lQuery := .F.
	dbSelectArea("SB9")
	SB9->(dbSetOrder(1))
	#IFDEF TOP
	    If TcSrvType()<>"AS/400"
			aStruSB9  := SB9->(dbStruct())
			cAliasSB9 := "SB9_DMEBA"
			lQuery    := .T.
	
 			cQuery := "SELECT * "
			cQuery += "FROM "+RetSqlName("SB9")+" SB9 "
			cQuery += "WHERE SB9.B9_FILIAL='"+xFilial("SB9")+"' AND "
			cQuery += "(SB9.B9_DATA = '" + dToS(dDtInicial) + "' OR SB9.B9_DATA = '" 
			cQuery += dToS(dDtFinal) + "') AND "
			cQuery += "SB9.D_E_L_E_T_=' ' "
			cQuery += "ORDER BY "+SqlOrder(SB9->(IndexKey()))
	
			cQuery := ChangeQuery(cQuery)
	
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB9)
	
			For nX := 1 To Len(aStruSB9)
				If aStruSB9[nX][2] <> "C"
					TcSetField(cAliasSB9,aStruSB9[nX][1],aStruSB9[nX][2],aStruSB9[nX][3],aStruSB9[nX][4])
				EndIf
			Next nX
		Else
	#ENDIF   
			dbSelectArea("SB9")
		    cIndex    	:= CriaTrab(NIL,.F.)
		    cCondicao 	:= 'B9_FILIAL == "' + xFilial("SB9") + '" .And. '
		   	cCondicao 	+= '(DTOS(B9_DATA) == "' + DTOS(dDtInicial) + '" .Or. '
		   	cCondicao 	+= 'DTOS(B9_DATA) == "' + DTOS(dDtFinal) + '") '
		   	cChave		:= 'B9_COD+DTOS(B9_DATA)'
		    IndRegua(cAliasSB9,cIndex,cChave,,cCondicao)
			nIndex	:=	RetIndex("SB9")
			#IFNDEF TOP
				dbSetIndex(cIndex+OrdBagExt())
				dbSelectArea("SB9")					
				dbSetOrder(nIndex+1)
			#ENDIF
	#IFDEF TOP
		Endif    
	#ENDIF
			                     
	(cAliasSB9)->(dbGoTop())
		
    R01->(dbGoTop())
    RecLock("R01",.F.)
	While !(cAliasSB9)->(Eof()) .And. (cAliasSB9)->B9_FILIAL == xFilial("SB9")
	    If (cAliasSB9)->B9_DATA == dDtInicial
			R01->ESTINI 	+= (cAliasSB9)->B9_VINI1
		Else                                        
			R01->ESTFIN 	+= (cAliasSB9)->B9_VINI1
		Endif
	    (cAliasSB9)->(dbSkip())
	Enddo 
	R01->ICMSREC := nValPago                                                                              
	MsUnLock()    

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DMEBATemp   ºAutor  ³Mary C. Hergert     º Data ³ 16/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria os arquivos temporarios                                  º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DMEBA                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function DMEBATemp()

	Local aTrbs	  	:= {}
	Local aStruR00	:= {}	
	Local aStruR01	:= {}
	Local aStruR02	:= {}
	Local aStruR03	:= {}
	Local aStruR04	:= {}
	Local aStruR05	:= {}
	Local aStruR30	:= {}
	
	Local cArqR00	:= ""
	Local cArqR01	:= ""
	Local cArqR02	:= ""
	Local cArqR03	:= ""
	Local cArqR04	:= ""
	Local cArqR05	:= ""
	Local cArqR30	:= ""

	AADD(aStruR00,{"TIPO"		,"C",002,0})
	AADD(aStruR00,{"IDENT"		,"C",005,0})
	AADD(aStruR00,{"MEIO"		,"C",001,0})
	AADD(aStruR00,{"CPF"		,"C",011,0})
	AADD(aStruR00,{"RESPONSA"	,"C",035,0})
	AADD(aStruR00,{"TEL"		,"C",016,0})	
	AADD(aStruR00,{"ANO"		,"C",004,0})
	//
	cArqR00	:=	CriaTrab(aStruR00)
	dbUseArea(.T.,__LocalDriver,cArqR00,"R00")
	IndRegua("R00",cArqR00,"TIPO")

	AADD(aStruR01,{"TIPO"		,"C",002,0})
	AADD(aStruR01,{"ANO"		,"N",004,0})
	AADD(aStruR01,{"IE"			,"N",008,0})
	AADD(aStruR01,{"RETIFICA"	,"C",001,0})
	AADD(aStruR01,{"BAIXA"		,"C",001,0})
	AADD(aStruR01,{"RAZAO"		,"C",050,0})	
	AADD(aStruR01,{"MUNIC"		,"C",005,0})
	AADD(aStruR01,{"INSP"		,"N",002,0})
	AADD(aStruR01,{"BALANCO"	,"C",008,0})
	AADD(aStruR01,{"CONDICAO"	,"C",001,0})	
	AADD(aStruR01,{"ESTINI"		,"N",012,2})
	AADD(aStruR01,{"ESTFIN"		,"N",012,2})
	AADD(aStruR01,{"ICMSREC"	,"N",012,2})
	AADD(aStruR01,{"TRANSP"		,"C",001,0})
	//
	cArqR01	:=	CriaTrab(aStruR01)
	dbUseArea(.T.,__LocalDriver,cArqR01,"R01")
	IndRegua("R01",cArqR01,"TIPO")

	AADD(aStruR02,{"TIPO"		,"C",002,0})
	AADD(aStruR02,{"ANO"		,"N",004,0})
	AADD(aStruR02,{"IE"			,"N",008,0})	
	AADD(aStruR02,{"VENDAS"		,"N",012,2})
	AADD(aStruR02,{"TRANSFEST"	,"N",012,2})
	AADD(aStruR02,{"SERVICO"	,"N",012,2})
	AADD(aStruR02,{"RECEITA"	,"N",012,2})
	AADD(aStruR02,{"TRANSFOUT"	,"N",012,2})
	AADD(aStruR02,{"CNAE"		,"C",007,0})
	//
	cArqR02	:=	CriaTrab(aStruR02)
	dbUseArea(.T.,__LocalDriver,cArqR02,"R02")
	IndRegua("R02",cArqR02,"TIPO")
    
	AADD(aStruR03,{"TIPO"		,"C",002,0})
	AADD(aStruR03,{"ANO"		,"N",004,0})
	AADD(aStruR03,{"IE"			,"N",008,0})	
	AADD(aStruR03,{"COMPRAEST"	,"N",012,2})
	AADD(aStruR03,{"TRANSFEST"	,"N",012,2})
	AADD(aStruR03,{"COMPRAOUT"	,"N",012,2})
	AADD(aStruR03,{"TRANSFOUT"	,"N",012,2})
	AADD(aStruR03,{"COMPRAEXT"	,"N",012,2})
	AADD(aStruR03,{"SERVICO"	,"N",012,2})
	AADD(aStruR03,{"DESPESAS"	,"N",012,2})
	//
	cArqR03	:=	CriaTrab(aStruR03)
	dbUseArea(.T.,__LocalDriver,cArqR03,"R03")
	IndRegua("R03",cArqR03,"TIPO")
     
	AADD(aStruR04,{"TIPO"		,"C",002,0})
	AADD(aStruR04,{"ANO"		,"N",004,0})
	AADD(aStruR04,{"IE"			,"N",008,0})	
	AADD(aStruR04,{"VENDATIVO"	,"N",012,2})
	AADD(aStruR04,{"VENDUSO"	,"N",012,2})
	AADD(aStruR04,{"COMPATIVO"	,"N",012,2})
	AADD(aStruR04,{"COMPUSO"	,"N",012,2})
	AADD(aStruR04,{"INIEXERC"	,"C",008,0})
	AADD(aStruR04,{"SALDOINI"	,"N",012,2})
	AADD(aStruR04,{"FINEXERC"	,"C",008,0})
	AADD(aStruR04,{"SALDOFIN"	,"N",012,2})
	//
	cArqR04	:=	CriaTrab(aStruR04)
	dbUseArea(.T.,__LocalDriver,cArqR04,"R04")
	IndRegua("R04",cArqR04,"TIPO")

	AADD(aStruR05,{"TIPO"		,"C",002,0})
	AADD(aStruR05,{"ANO"		,"N",004,0})
	AADD(aStruR05,{"IE"			,"N",008,0})	
	AADD(aStruR05,{"MES"		,"C",002,0})
	AADD(aStruR05,{"PAGTO"		,"D",008,0})
	AADD(aStruR05,{"VALPAGO"	,"N",012,2})   
	AADD(aStruR05,{"EMPREGADOS"	,"N",007,0})	
	//
 	cArqR05	:=	CriaTrab(aStruR05)
	dbUseArea(.T.,__LocalDriver,cArqR05,"R05")
	IndRegua("R05",cArqR05,"MES")

	AADD(aStruR30,{"TIPO"		,"C",002,0})
	AADD(aStruR30,{"ANO"		,"N",004,0})
	AADD(aStruR30,{"IE"			,"N",008,0})	
	AADD(aStruR30,{"ES"			,"C",001,0})
	AADD(aStruR30,{"MUNIC"		,"C",005,0})
	AADD(aStruR30,{"VALOR"		,"N",012,2})   
	//
 	cArqR30	:=	CriaTrab(aStruR30)
	dbUseArea(.T.,__LocalDriver,cArqR30,"R30")
	IndRegua("R30",cArqR30,"MUNIC+ES")

	aTrbs := {{cArqr02,"R00"},{cArqr02,"R01"},{cArqr02,"R02"},{cArqr03,"R03"},{cArqr04,"R04"},{cArqr05,"R05"},{cArqr02,"R30"}}

Return aTrbs

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DMEBADel    ºAutor  ³Mary C. Hergert     º Data ³ 16/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta os arquivos temporarios processados                    º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³DMEBA                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/         
Function DMEBADel(aDelArqs)

	Local aAreaDel := GetArea()
	Local nI := 0
	
	For nI:= 1 To Len(aDelArqs)
		If File(aDelArqs[nI,1]+GetDBExtension())
			dbSelectArea(aDelArqs[ni,2])
			dbCloseArea()
			Ferase(aDelArqs[nI,1]+GetDBExtension())
			Ferase(aDelArqs[nI,1]+OrdBagExt())
		Endif	
	Next
	
	RestArea(aAreaDel)
	
Return
	
	