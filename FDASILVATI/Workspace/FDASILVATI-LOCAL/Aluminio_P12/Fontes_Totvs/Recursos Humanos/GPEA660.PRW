#INCLUDE "PROTHEUS.CH"
#INCLUDE "FONT.CH"                                           
#INCLUDE "COLORS.CH"
#INCLUDE "GPEA660.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GPEA660   ºAutor  ³Valdeci Lira        º Data ³  07/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Manutencao da tabela RGC [ Localidade de Pagamento ]       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±º         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºProgramador ³ Data   ³ BOPS ³  Motivo da Alteracao                     º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºAdemar Jr.  ³07/10/08³154177³-Alterado o Titulo e a Descricao do cam-  º±±
±±º            ³        ³      ³po RGC_CDAREA.                            º±±
±±ºAbel Ribeiro³20/11/08³------³-Incluido opcao ModFol 2 para Colombia    º±±
±±³Juscelino   ³ 06/01/09 ³FNC-8699³Foi incluido a chamada da função      ³±±
±±³            ³          ³/2008   ³Gp10AjuSXB() que se encontra no fonte ³±±
±±º            ³        ³          ³GPEA010 que faz ajuste no SXB.        º±± 
±±³Tiago Malta ³26/11/09³          ³Retirado a função AcertSX3 alteração  º±± 
±±³            ³        ³          ³ de dicionario.                       º±± 
±±³            ³        ³          ³Retirado a chamada da função          º±± 
±±³            ³        ³          ³ Gp10AjuSXB.                          ³±±
±±³Mohanad Odeh³05/04/12³08517/2012³Criação de validação na exclusão do   º±±
±±³            ³        ³    TETJHT³registro                              º±±
±±³Marcelo Far.³14/02/13³Requisito ³Habilitacao para utilizacao Brasil    º±±
±±³            ³        ³    127_04³                                      º±±
±±³Mariana M.  ³21/11/13³TIAAD4    ³Efetuado ajuste para que o sistema nãoº±± 
±±³            ³        ³    	   ³gere error.log ao excluir uma locali- º±±
±±³            ³        ³    	   ³dade de pagamento dos Beneficios.  	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEA660()

    If( MV_MODFOL == "2" ) .OR. (cPaisLoc == "COL") .OR. (cPaisLoc == "BRA")
		Private cCadastro := OemToAnsi(STR0001)
		AxCadastro("RGC", cCadastro, "GP660Excl()" )
  	Else
		Help("",1,"NAO_DISPONIVEL",,OemToAnsi(STR0002),5,0 ) //"Verifique o parametro MV_MODFOL!"
  	EndIf

Return (.T.)

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Função    ³GP660Excl   ³Autor³Mohanad Odeh     ³ Data ³05/04/2012      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Valida Exclusão de Localidade do Pagamento verificando se   ³
³          ³está em uso no cadastro de funcionários						³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³³GP660Excl()										        ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³vide parametros formais 									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³GPEA660()	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Function GP660Excl(cAlias,nReg,nOpc)
Local lRet := .T.
Local aArea := GetArea()
Local aAreaSRA		:= SRA->( GetArea() )

DbSelectArea("SRA")
DbSetOrder(1)
While !Eof()  

If cPaisLoc <> "BRA"
	If xFilial("RGC", RA_FILIAL) == RGC->RGC_FILIAL .AND. SRA->RA_KEYLOC == RGC->RGC_KEYLOC
		lRet := .F.
		Exit
	EndIf
Else
	If xFilial("RGC", RA_FILIAL) == RGC->RGC_FILIAL .AND. SRA->RA_LOCBNF == RGC->RGC_KEYLOC
    	lRet := .F.
    	Exit
	EndIf
EndIf

DbSkip()
EndDo

If !lRet
	Alert(OemToAnsi(STR0003)) // "Este registro não pode ser excluído, pois está em uso no cadastro de Funcionários"
EndIf

RestArea(aAreaSRA)
RestArea(aArea)
Return lRet