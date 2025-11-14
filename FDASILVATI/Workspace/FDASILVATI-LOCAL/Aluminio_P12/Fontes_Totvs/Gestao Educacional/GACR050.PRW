#INCLUDE "GACR050.CH"
#Include "PROTHEUS.CH"
/*  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GACR050   ºAutor  ³Andre Veiga         º Data ³  03/03/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz a impressao das etiquetas com o numero de chamada       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SIGAGAC                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GACR050
Local oReport

oReport := ReportDef()
oReport:PrintDialog()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Eduardo de Souza      ³ Data ³31/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de ficha catalografica                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GACR050                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GACR050                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportDef()

Local oReport
Local cPerg	:= "GAC050"
Local cAlias	:= GetNextAlias()
Local cAutores	:= "" 
Local nLin      := 1

Pergunte(cPerg,.F.)
oReport := TReport():New("GACR050",STR0003,cPerg,{|oReport| ReportPrint(oReport, @cAlias)},STR0001+STR0002) 

Do Case
	Case MV_PAR09 == 1 //Livros
		oSection1 := TRSection():New(oReport,STR0003,{"JM0"})
		TRCell():New(oSection1,"COLUNA1",/*cAlias*/," ",/*cPicture*/,25,.F.,/*bBlock*/)		
		TRCell():New(oSection1,"COLUNA2",/*cAlias*/," ",/*cPicture*/,100,.F.,/*bBlock*/)		
		
	Case MV_PAR09 == 2 //Periodicos
		oSection1 := TRSection():New(oReport,STR0003,{"JM0","JM1", "SA2","JA3","JMC","JM9"})
		TRCell():New(oSection1,"COLUNA1",/*cAlias*/," ",/*cPicture*/,25,.F.,/*bBlock*/)		
		TRCell():New(oSection1,"COLUNA2",/*cAlias*/," ",/*cPicture*/,100,.F.,/*bBlock*/)		
  
	Case MV_PAR09 == 3 //Teses
		oSection1 := TRSection():New(oReport,STR0003,{"JM0","JM1", "SA2","JA3","JMC","JM9"})
		TRCell():New(oSection1,"COLUNA1",/*cAlias*/," ",/*cPicture*/,25,.F.,/*bBlock*/)		
		TRCell():New(oSection1,"COLUNA2",/*cAlias*/," ",/*cPicture*/,100,.F.,/*bBlock*/)		
		
EndCase

oReport:SetPortrait()

Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Eduardo de Souza       ³ Data ³31/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ReportPrint(oReport, cAlias)
Local oSection1	:= oReport:Section(1)
Local cFilUser  := oSection1:GetSQLExp()
Local cWhere    := Iif(!Empty(cFilUser),"%AND " + cFilUser + "%", "%%")
Local cTpPubl	:= Iif(MV_PAR09==1,"JM3", Iif(MV_PAR09==2,"JM4","JM5"))
Local cVolume, cAutor := ''
Local aAliasArea

oSection1:BeginQuery()

If MV_PAR09 == 1 //Livros
		BeginSQL Alias cAlias
		select JM0.JM0_TITULO, JM3.JM3_LIVRO, JM1.JM1_EXEMPL, JM1.JM1_CHAMAD, JM1.JM1_DTAQUI, JM0.JM0_PUBLIC, JM0.JM0_TPPUBL,
			JMH.JMH_ASSUNT, JMH.JMH_DESCRI, JM1.JM1_TOMBO, JM0.JM0_LOCAL, JM3.JM3_EDITOR,JM3.JM3_EDILOJ, JM3.JM3_PAGINA, 
			JM0.JM0_ANO,JM1.JM1_EDICAO, JA3.JA3_DESLOC
		from                        
		%table:JA3% JA3,
		%table:JM0% JM0
		left outer join 
		%table:JMH% JMH
		on JM0.JM0_ASSUNT = JMH.JMH_ASSUNT
		and JM0.%NotDel%
		and JM0.JM0_FILIAL = %xFilial:JM0%
		and JMH.%NotDel%
		and JMH.JMH_FILIAL = %xFilial:JMH%, 
		%table:JM1% JM1, 
		%table:JM3% JM3
		where
		JM0.JM0_FILIAL = %xFilial:JM0%
		and JM1.JM1_FILIAL = %xFilial:JM1%
		and JM3.JM3_FILIAL = %xFilial:JM3%
		and JM1.JM1_DTAQUI between %Exp:MV_PAR01% and %Exp:MV_PAR02%
		and JM1.JM1_EXEMPL between %Exp:MV_PAR03% and %Exp:MV_PAR04%
		and JM0.JM0_PUBLIC between %Exp:MV_PAR05% and %Exp:MV_PAR06%
		and JM1.JM1_CHAMAD between %Exp:MV_PAR07% and %Exp:MV_PAR08%
		and JM0.JM0_TPPUBL = %Exp:cTpPubl%
		and JM0.JM0_PUBLIC = JM1.JM1_PUBLIC 
		and JM0.JM0_PUBLIC = JM3.JM3_PUBLIC 
		and JM0.%NotDel%
		and JM1.%NotDel%
		and JM3.%NotDel%
		and JM1.JM1_LOCACE = JA3.JA3_CODLOC
		and JA3.%NotDel%
		%Exp:cWhere%
		order by JM0.JM0_PUBLIC , JM1.JM1_EXEMPL
		EndSQL
	
ElseIf MV_PAR09 ==2 //Periodicos
		BeginSQL Alias cAlias 
		Select 
			JM0.JM0_TITULO, JM4.JM4_EDITOR, JM4.JM4_EDILOJ, JM0.JM0_LOCAL, JM1.JM1_CHAMAD, JM1.JM1_VOLUME,
			JM1.JM1_EDICAO, JM0.JM0_PUBLIC, JM1.JM1_EXEMPL, JM0.JM0_ANO, JA3.JA3_DESLOC
		From 
			%table:JA3% JA3, %table:JM0% JM0, %table:JM1% JM1, %table:JM4% JM4
		Where
		     	JM0.JM0_FILIAL = %xFilial:JM0%  
			and JM1.JM1_FILIAL = %xFilial:JM1% 
			and JM4.JM4_FILIAL = %xFilial:JM4% 
			and JM1.JM1_DTAQUI between %Exp:MV_PAR01% and %Exp:MV_PAR02%
			and JM1.JM1_EXEMPL between %Exp:MV_PAR03% and %Exp:MV_PAR04%
			and JM0.JM0_PUBLIC between %Exp:MV_PAR05% and %Exp:MV_PAR06%
			and JM1.JM1_CHAMAD between %Exp:MV_PAR07% and %Exp:MV_PAR08%
			and JM0.JM0_TPPUBL = 'JM4'
			and JM0.JM0_PUBLIC = JM1.JM1_PUBLIC  	
			and JM0.JM0_PUBLIC = JM4.JM4_PUBLIC
			and JM0.%NotDel%
			and JM1.%NotDel%
			and JM4.%NotDel% 
			and JM1.JM1_LOCACE = JA3.JA3_CODLOC
			and JA3.%NotDel%  
			%Exp:cWhere%
		order by JM0.JM0_PUBLIC , JM1.JM1_EXEMPL 
		EndSQL
Else // Teses
	BeginSQL Alias cAlias

	Select
		JM0.JM0_TITULO, JM1.JM1_CHAMAD, JM0.JM0_PUBLIC, JM1.JM1_TOMBO, JM0.JM0_LOCAL, JM5.JM5_DTDEP,
		JM5.JM5_PAGINA, JM1.JM1_VOLUME, JM5.JM5_INSTRU,JMH.JMH_ASSUNT, JM0.JM0_ANO, JM5.JM5_ORIENT,JA3.JA3_DESLOC
	From                     
	   	%table:JA3% JA3, %table:JM0% JM0
		left outer join
		%table:JMH% JMH
		on JM0.JM0_ASSUNT = JMH.JMH_ASSUNT
		and JM0.%NotDel%
		and JMH.%NotDel%,
		%table:JM1% JM1,
		%table:JM5% JM5
	Where
		JM0.JM0_FILIAL = %xFilial:JM0%
		and JM1.JM1_FILIAL = %xFilial:JM1%
		and JM5.JM5_FILIAL = %xFilial:JM5%
		and JM1.JM1_DTAQUI between %Exp:MV_PAR01% and %Exp:MV_PAR02%
		and JM1.JM1_EXEMPL between %Exp:MV_PAR03% and %Exp:MV_PAR04%
		and JM0.JM0_PUBLIC between %Exp:MV_PAR05% and %Exp:MV_PAR06%
		and JM1.JM1_CHAMAD between %Exp:MV_PAR07% and %Exp:MV_PAR08%
		and JM0.JM0_TPPUBL = 'JM5'
		and JM0.JM0_PUBLIC = JM1.JM1_PUBLIC
		and JM0.JM0_PUBLIC = JM5.JM5_PUBLIC
		and JM0.%NotDel%
		and JM1.%NotDel%
		and JM5.%NotDel%
		and JM1.JM1_LOCACE = JA3.JA3_CODLOC 
		and JA3.%NotDel%
		%Exp:cWhere%	
		order by JM0.JM0_PUBLIC , JM1.JM1_EXEMPL
	EndSQL		
Endif

oSection1:EndQuery()	

oSection1:SetLeftMargin(5)

oSection1:Init()
oSection1:SetLineBreak(.T.)

While !(cAlias)->(EOF())                                       
	
	Do Case
		Case MV_PAR09 == 1 //Livros
	
		    cPublic := (cAlias)->JM0_PUBLIC    
	
			oSection1:Cell("COLUNA1"):SetValue((cAlias)->JM1_CHAMAD)    
		
			oSection1:Cell("COLUNA2"):Enable()	
			oSection1:Cell("COLUNA2"):SetValue(" / " + STR0004 +(cAlias)->JA3_DESLOC)
		 	oSection1:PrintLine()
			oSection1:Cell("COLUNA1"):Hide()	
	
			aAliasArea := GetArea(cAlias)
			cAutor := GACRAutor(cPublic)
			RestArea(aAliasArea)
		
			oSection1:Cell("COLUNA2"):SetValue(Alltrim((cAlias)->JM0_TITULO) + " / " + cAutor + " -- " + Alltrim((cAlias)->JM1_EDICAO) + " -- " + " , " + Alltrim((cAlias)->JM0_LOCAL) + " , " + (cAlias)->JM0_ANO + " , " + cValToChar((cAlias)->JM3_PAGINA) + "p ")
		 	oSection1:PrintLine()
		  	
		   	oSection1:Cell("COLUNA1"):Show()	
			oSection1:Cell("COLUNA1"):SetValue((cAlias)->JM1_TOMBO)
			oSection1:Cell("COLUNA2"):SetValue((cAlias)->JM0_ANO + ", " + cValToChar((cAlias)->JM3_PAGINA) + "p " )
		 	oSection1:PrintLine()                   
	        
			oReport:SkipLine()
			oReport:ThinLine()
		
		Case MV_PAR09 == 2 //Periodicos         

			oSection1:Cell("COLUNA1"):SetValue(Alltrim((cAlias)->JM1_CHAMAD)) 
		 	oSection1:PrintLine()
		 	oReport:SkipLine()	        

			oSection1:Cell("COLUNA1"):Hide()	
			oSection1:Cell("COLUNA2"):SetValue(STR0004 +(cAlias)->JA3_DESLOC)
		 	oSection1:PrintLine()
			                  
			oSection1:Cell("COLUNA2"):SetValue(	Alltrim((cAlias)->JM0_TITULO))
		 	oSection1:PrintLine()  

			cVolume:= Alltrim( Posicione("JMC",1,xFilial("JMC")+(cAlias)->JM1_VOLUME,"JMC_DESCRI") ) 
					 	
		 	oSection1:Cell("COLUNA2"):SetValue("(" + Alltrim( Posicione( "SA2",1,xFilial("SA2")+(cAlias)->JM4_EDITOR+(cAlias)->JM4_EDILOJ,"A2_NOME")) +;
		 		") -- " + Alltrim( Posicione("JM9",1,xFilial("JM9")+(cAlias)->JM0_LOCAL,"JM9_DESCRI")) + 	"," + cVolume + "," + ;
		 		(cAlias)->JM0_ANO)
		 	oSection1:PrintLine()  
		 	
		 	oReport:SkipLine()	        
	
			oSection1:Cell("COLUNA2"):SetValue((cAlias)->JM0_ANO + ", " + cVolume + ", (" + (cAlias)->JM1_EDICAO + ")")
		 	oSection1:PrintLine()  
			
			oReport:SkipLine()
			oReport:ThinLine()
		
	
		Case MV_PAR09 == 3 // Teses
	
		    cPublic := (cAlias)->JM0_PUBLIC
	        
			oReport:SkipLine()
			oSection1:Cell("COLUNA1"):Enable()
			oSection1:Cell("COLUNA2"):Enable()
			oSection1:Cell("COLUNA1"):Show()
			oSection1:Cell("COLUNA2"):Show()		
					
			oSection1:Cell("COLUNA1"):SetValue((cAlias)->JM1_CHAMAD) 
		
			oSection1:Cell("COLUNA2"):SetValue(STR0004 + (cAlias)->JA3_DESLOC)
		 	oSection1:PrintLine()
			 
			oReport:SkipLine()
	
			oSection1:Cell("COLUNA1"):Hide()
			oSection1:Cell("COLUNA2"):Enable()
			
			aAliasArea := GetArea(cAlias)
			cAutor := GACRAutor(cPublic)
			RestArea(aAliasArea)
			
			oSection1:Cell("COLUNA2"):SetValue(	Alltrim((cAlias)->JM0_TITULO) + "/ " + cAutor+ " -- " 		 + ;
				Alltrim( Posicione("JM9",1,xFilial("JM9")+ (cAlias)->JM0_LOCAL,"JM9->JM9_DESCRI") ) + ", " + ;
				(cAlias)->JM0_ANO + ", " + Alltrim( Posicione("JMC",1,xFilial("JMC")+(cAlias)->JM1_VOLUME,"JMC->JMC_DESCRI") ) + ", "	 + ;
				cValToChar((cAlias)->JM5_PAGINA) + "p " )
		 	oSection1:PrintLine()
			
			oSection1:Cell("COLUNA1"):Show()
			oSection1:Cell("COLUNA1"):SetValue((cAlias)->JM1_TOMBO)
			oSection1:Cell("COLUNA2"):SetValue(Tabela("26",(cAlias)->JM5_INSTRU,.F.) + "," + cValToChar((cAlias)->JM5_DTDEP) + ", ")  //TABELA 26
		 	oSection1:PrintLine()
	
			oSection1:Cell("COLUNA1"):Hide()
	
			oSection1:Cell("COLUNA2"):SetValue(	Posicione("JMH",1,xFilial("JMH")+(cAlias)->JMH_ASSUNT,"JMH_DESCRI"))
		 	oSection1:PrintLine()
			oReport:SkipLine()
			oReport:ThinLine()	   	
	EndCase	
	(cAlias)->( dbSkip() )       
Enddo

oSection1:Finish()
	
Return oReport


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GACRAutor  ³ Autor ³Cristina Santana       ³ Data ³31/Jan/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna os autores de determinada publicacao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GACRAutor(cPublic,oReport)

Local aAutores := {}
Local nX  := 0
Local cAutor := " "
Local cAlias1 := "TRBAUTOR"

If MV_PAR09==1
	BeginSQL Alias cAlias1
	Select JM3.JM3_PUBLIC, JMF.JMF_NOME, JMF.JMF_AUTOR
		From %table:JMF% JMF, %table:JMR% JMR, %table:JM3% JM3, %table:JM0% JM0
		Where 
			JM0.JM0_FILIAL = %xFilial:JM0%
			and JM3.JM3_FILIAL = %xFilial:JM3%
			and JM0.JM0_TPPUBL = 'JM3'
			and JM3.JM3_PUBLIC = %Exp:cPublic% 
			and JM0.JM0_PUBLIC = JM3.JM3_PUBLIC
			and JMF.JMF_AUTOR  = JMR.JMR_AUTOR
			and JM3.JM3_LIVRO  = JMR.JMR_LIVRO
			and JM0.%NotDel%
			and JM3.%NotDel%
			and JMF.%NotDel%
			and JMR.%NotDel%
	EndSQL
Else
	BeginSQL Alias cAlias1
	Select JM5.JM5_PUBLIC, JMF.JMF_NOME, JMF.JMF_AUTOR
		From %table:JMF% JMF, %table:JMS% JMS, %table:JM5% JM5, %table:JM0% JM0
		Where 
			JM0.JM0_FILIAL = %xFilial:JM0%
			and JM5.JM5_FILIAL = %xFilial:JM5%
			and JM0.JM0_TPPUBL = 'JM5'
			and JM5.JM5_PUBLIC = %Exp:cPublic% 
			and JM0.JM0_PUBLIC = JM5.JM5_PUBLIC
			and JMF.JMF_AUTOR  = JMS.JMS_AUTOR
			and JM5.JM5_DOCUM  = JMS.JMS_DOCUM
			and JM0.%NotDel%
			and JM5.%NotDel%
			and JMF.%NotDel%
			and JMS.%NotDel%
	EndSQL
Endif
	
While (cAlias1)->(!Eof()) .And. Iif(MV_PAR09==1, (cAlias1)->JM3_PUBLIC == cPublic,(cAlias1)->JM5_PUBLIC == cPublic)
	 aAdd( aAutores, { (cAlias1)->JMF_AUTOR, Alltrim(JMF_NOME) } )	
     (cAlias1)->(dbSkip())
Enddo

For nX := 1 to Len( aAutores )
	cAutor += aAutores[nX][2] + ', '
Next nX                                                   

cAutor := Substr(cAutor, 2, Len(cAutor)-3)
(cAlias1)->(dbCloseArea())

DbSelectArea("JA2")

Return cAutor
