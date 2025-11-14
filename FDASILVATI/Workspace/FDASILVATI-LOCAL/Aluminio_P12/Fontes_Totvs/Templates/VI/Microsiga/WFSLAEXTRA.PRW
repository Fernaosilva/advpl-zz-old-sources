/**********************************************************************************/
/** Programa de Workflow que envia o EXTRATO CONSOLIDADO DE ATENDIMENTO AO SLA   **/
/** Autor : Marcelo Bomura Abe													 **/
/** Requisitante : Armando T. Buchina											 **/
/** Data de Criação : 20/06/06													 **/
/** Ambiente : Protheus 8 - ADS													 **/
/** Módulo : SigaPRC 															 **/
/**********************************************************************************/

#include "tbiconn.ch"                 
#include "protheus.ch"
#define	BARRA_DIV	"<tr height=17 style='height:12.75pt'><td height=17 colspan=6 class=xl43 style='height:12.75pt;mso-ignore:colspan'>&nbsp;</td></tr>"
#define	BARRA_DIV2	"<tr height=5 style='height:5'><td height=5 colspan=6 class=xl47 style='height:5;mso-ignore:colspan'>&nbsp;</td></tr>"
#define PENDENTES    "Atrasados no Mês"
#define ATRASADOS    "Encer.c/Atraso no Mês"
#define DISTR_ATRAS  "Distr. Atrasada no Mês"
#define TOTALGERAL   "TOTAL GERAL"
#define TOTAL        "Total do Dia"
#define DISTR        "0Em Distribuição"

/*********************************************************************************/
/** O programa monta um array multidimensional :                                **/
/** {{Area GDP, Tipo Ocorrência, Dias Resol,Quant. Bops, Quant. Resolvidos},..}  **/
/** Este array será usado para preenchimento do HTML do Workflow				**/ 
/*********************************************************************************/
User Function WFSLAExtra(cEmp,cFil,dDate,lMes)
Local aDados:={},i,aTotais
Default lMes:=.F.
Private dDataRef,lMensal

   lMensal:=lMes
   //Roda via Job na empresa 00 filial 00
   RpcSetType(3)   
   Prepare Environment Empresa cEmp Filial cFil 
   SetHideInd(.T.)                              
   
   if lMensal 
      Console('Mensal')
   else 
      Console('Diário')
   endif
   
   if lMensal //Sempre executado no dia 1o do mês seguinte. Retrocedo para o último dia do mês anterior
      dDataRef := CTOD('01/'+ALLTRIM(STR(INT(MONTH(dDate))))+'/'+ALLTRIM(STR(INT(YEAR(dDate)))) )-1
   else
      dDataRef := dDate
   endif   
   Console(DTOC(dDataRef))
   Console("Iniciando Preenchimento dos Arrays: "+DTOC(Date())+'/'+Time())
   FillFaixas(@aDados)
   aTotais:=TotalGeral(aDados)
   For i:=1 to Len(aTotais)
      AADD(aDados,aTotais[i])
   next i
   aSort(aDados,,,{|x,y| x[1]+x[2]+x[3]<y[1]+y[2]+y[3]})
   Console("Iniciando Processo de Workflow: "+Time())
   BuildWF(AcertaArray(aDados))                      
   Console("Finalizando Processo de Workflow: "+DTOC(Date())+'/'+Time())   
return

/*********************************************************************************/
/** Preenche o array com informações dos Bops cujo vencimento do SLA é a data   **/
/** atual.																	    **/
/*********************************************************************************/	 			
Static Function FillFaixas(aDados)
Local cFilter:=''
Local cIndex, nIndex
Local nDiasFaixa :=0 , cOcorrencia:='', cNumSLA,cPrazo

   	
   	/**************************************************************/
   	/**     Bops com Vencimento do SLA na data do sistema        **/
   	/**************************************************************/
 	dbSelectArea('ZXC')   //Arquivo de SLA's                       
   	dbSetOrder(1)  //Area+NumSLA+item
    dbSeek(xFilial()+'1')
    
   	While !Eof() .and. ZXC_FILIAL=xFilial() .and. ZXC_AREA='1' 

   	   cNumSLA  :=ZXC->ZXC_NUMSLA  
   	   
   	   nDiasFaixa := 0

   	   //Pego o último item da ocorrência que contém o SLA.
   	   While !Eof() .and. cNumSLA == ZXC->ZXC_NUMSLA .and. ZXC_FILIAL=xFilial() .and. ZXC_AREA='1'
   	     dbSkip() 
   	   end
   	   dbSkip(-1)	   

   	   if !lMensal 
     	   //Verifico se a data do SLA é a corrente(hoje)
     	   If DTOS(ZXC_DATALF) <> DTOS(dDataRef)
   	          dbSkip()
   	          Loop
           endif
       else //Se mensal, verifico se o SLA é do Mês.
           If ! (MONTH(ZXC_DATALF)=MONTH(dDataref) .AND. YEAR(ZXC_DATALF)=YEAR(dDataref))
 	          dbSkip()
   	          Loop          
           endif
       endif                    
	   	   
   	   dbSelectArea('ZZ7')   //Arquivo de Bops
   	   dbSetOrder(1)  //Número do Bops+Versão
   	   If dbSeek(xFilial()+Substr(ZXC->ZXC_DOC,1,Len(ZZ7->ZZ7_NUMPRC))+ZXC->ZXC_VERSAO) 

		  if ZZ7_STATUS='R' //bops foi rejeitado
		     dbSelectArea('ZXC')
		     dbSKIP()
		     Loop
		  endif
		  
          //Descrição do Tipo de Ocorrência
          dbSelectArea("ZZ9")
          dbSetOrder(1)
		  If dbSeek(xFilial()+ZZ7->ZZ7_TPOCOR) 
		     cOcorrencia:=ZZ9_DESCR
		  else
		     cOcorrencia:=''
		  endif                    

          //Pego o número de dias do prazo SLA.
          dbSelectArea("ZXB")
          dbSetOrder(1)  //Area+Produto+Rotina+Complexidade+Tipo
          If dbSeek(xFilial()+'1'+ZZ7->ZZ7_PRODUT+SPACE(20)+ZZ7->ZZ7_COMPLX+ZZ7->ZZ7_TPOCOR)
             nDiasFaixa := INT(ZXB->ZXB_PRAZOR/8) //calculo em número de dias
          endif                                                              
          
          cPrazo:=ALLTRIM(Str(nDiasFaixa))
          if nDiasFaixa=0 
            if ZZ7->ZZ7_IDPASS='000003' //Em Distribuição
             cPrazo:=DISTR
            endif  
          endif          
          
	      dbSelectArea("ZZ7")   	         
       
   	      If ZXC->ZXC_DATASO <> CTOD("")  //Já Resolvido antes do SLA
    
   	   		 //Insere valores no array
   	   		 Console('1-'+ZZ7_NUMPRC+' '+ZZ7_VERSAO+' '+ZZ7_AREA+' '+ZZ7_TPOCOR+' '+ZZ7_IDPASS)
   	   		 FillArray(@aDados,ZZ7_AREA,cOcorrencia,cPrazo,1,1)   

		  else //Bops Em Aberto	

   	   		 Console('1-'+ZZ7_NUMPRC+' '+ZZ7_VERSAO+' '+ZZ7_AREA+' '+ZZ7_TPOCOR+' '+ZZ7_IDPASS)
             FillArray(@aDados,ZZ7_AREA,cOcorrencia,cPrazo,1,0) 
            
   	      endif
   	   endif   

   	   dbSelectArea('ZXC')
	   dbSkip()   	   
  	    
   	end
   	
 	
	/**************************************************************/
   	/**        Bops Encerrados com Atraso no Mês                 **/
   	/**************************************************************/

 	dbSelectArea('ZZ7')
   	dbSetOrder(1)  //Area+Status+DataLimiteSLA 	
   	cFilter := "ZZ7_FILIAL=='"+xFilial("ZZ7")+"' .And. "
   	cFilter += "MONTH(ZZ7_DATA)=MONTH(STOD('"+DTOS(dDataRef)+"')) .and. YEAR(ZZ7_DATA)=YEAR(STOD('"+DTOS(dDataRef)+"') ) .and. "
   	cFilter += " ZZ7_NUMSLA <> SPACE(10) .and. (ZZ7_STATUS='E' .or. ZZ7_STATUS='V') " 
   	Console( '2 - '+cFilter )
   	cIndex   := CriaTrab("",.F.)
   	IndRegua("ZZ7",cIndex,IndexKey(),,cFilter) 
   	nIndex := RetIndex("ZZ7")
    #IFNDEF TOP
	   dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndex+1)
	dbGotop()
   	
   	While !eof()

	   //Busco no ZXC o SLA para ver se foi encerrado com atraso
	   dbSelectArea("ZXC")
	   dbSetOrder(3)  //Area+Bops+TipoDoc+Versão+NumSLA+ItemSLA
	   if dbSeek(xfilial()+'1'+ZZ7->ZZ7_NUMPRC+'1'+ZZ7->ZZ7_VERSAO)
	      cNumSLA := ZXC_NUMSLA
	      //Pego a última ocorrência
	      While !Eof() .and. cNumSLA = ZXC_NUMSLA
	         dbskip()
	      end       
	      dbskip(-1)
	      if (ZXC_DATASO > ZXC_DATALF) .OR. (ZXC_DATASO=ZXC_DATALF .AND. ZXC_TEMPSO > ZXC_TEMPLF )  //Encerrados com Atraso
             //Descrição do Tipo de Ocorrência
	         dbSelectArea("ZZ9")
	         dbSetOrder(1)
 	         If dbSeek(xFilial()+ZZ7->ZZ7_TPOCOR) 
  	  	        cOcorrencia:=ZZ9_DESCR
  	   	     else
	   	        cOcorrencia:=''
  	   		 endif    
   	   		 Console('2-'+ZZ7->ZZ7_NUMPRC+' '+ZZ7->ZZ7_VERSAO+' '+ZZ7->ZZ7_AREA+' '+ZZ7->ZZ7_TPOCOR+' '+ZZ7->ZZ7_IDPASS)
             FillArray(@aDados,ZZ7->ZZ7_AREA,cOcorrencia,ATRASADOS,1,1)         	   
          endif 	         
	   endif

       dbSelectArea("ZZ7")
   	   dbSkip()
   	    
   	end
   	
	
	/**************************************************************/
   	/**Bops Em Aberto do MÊS e ATRASADOS                         **/
   	/**************************************************************/
   	dbSelectArea('ZXC')   //Arquivo de SLA's                       
   	dbSetOrder(1)  //Area+Status+DataLimiteSLA 	
   	//Filtra Bops Encerrados mas com atraso 	
   	cFilter := "ZXC_FILIAL=='"+xFilial("ZXC")+"'.And. "
   	cFilter += "ZXC_DATASO=CTOD('') .and. "
   	cFilter += "( (DTOS(ZXC_DATALF) < '"+DTOS(dDataRef)+"') .or. ( DTOS(ZXC_DATALF)='"+DTOS(dDataRef)+"' .and. ZXC_TEMPLF < SUBS(TIME(),1,2)+SUBS(TIME(),4,2) ) ) "   
   	cFilter += " .and. ZXC_AREA='1'" 
   	Console( '3 - '+cFilter )   	
   	cIndex   := CriaTrab("",.F.)
   	IndRegua("ZXC",cIndex,IndexKey(),,cFilter) 
   	nIndex := RetIndex("ZXC")
    #IFNDEF TOP
	   dbSetIndex(cIndex+OrdBagExt())
	#ENDIF
	dbSetOrder(nIndex+1)
	dbGotop()
    
    While !Eof()
       
   	   dbSelectArea('ZZ7')   //Arquivo de Bops
   	   dbSetOrder(1)  //Número do Bops+Versão
   	   If dbSeek(xFilial()+Substr(ZXC->ZXC_DOC,1,Len(ZZ7->ZZ7_NUMPRC))+ZXC->ZXC_VERSAO) 
		
		  //Se não for Bops aberto no mês corrente, pulo.
		  if !(MONTH(ZZ7_DATA)=MONTH(dDataRef) .and. YEAR(ZZ7_DATA)=YEAR(dDataRef))
		    dbSelectArea("ZXC")
		    dbskip()
		    loop
		  endif 	     
		  
          //Descrição do Tipo de Ocorrência
          dbSelectArea("ZZ9")
          dbSetOrder(1)                          	
		  If dbSeek(xFilial()+ZZ7->ZZ7_TPOCOR) 
		     cOcorrencia:=ZZ9_DESCR
		  else
		     cOcorrencia:=''
		  endif                    

		  dbSelectArea("ZZ7")

          //Insere valores no array
          //999 - Indica Bops em Aberto atrasados
    	  Console('3-'+ZZ7_NUMPRC+' '+ZZ7_VERSAO+' '+ZZ7_AREA+' '+ZZ7_TPOCOR+' '+ZZ7_IDPASS)
    	  
    	  if ZZ7_IDPASS='000003' //Em Distribuição
      	    FillArray(@aDados,ZZ7_AREA,cOcorrencia,DISTR_ATRAS,1,0)
    	  else
     	    FillArray(@aDados,ZZ7_AREA,cOcorrencia,PENDENTES,1,0)      
     	  end 	  

   	   endif
 
       dbselectArea('ZXC')
       dbSkip()
          
    end 


Return

/*********************************************************************************/
/** Preenche o array de dados. aDados é passado por referência                  **/
*********************************************************************************/
Static Function FillArray(aDados,GDP,Tipo,Dias,Quant,Resolvidos)
Local nPos:=0

   nPos:= Ascan(aDados,{|x| x[1]=GDP .and. x[2]=Tipo .and. x[3]=Dias})
   if nPos = 0 //Não existe combinação, crio uma.
      aadd(aDados,{GDP,Tipo,Dias,Quant,Resolvidos})
   else 
       aDados[nPos][4]+=Quant
       aDados[nPos][5]+=Resolvidos   
   endif
   
Return 

/*********************************************************************************/
/* Prepara o Array para o modo esperado do HTML                                  */
/*********************************************************************************/
Static Function AcertaArray(aDados)
Local aSub:={},aGDPs:={},i,j,k,l,cArea:='',cTipo:='',nArea,cPorcent,nTotal1,nTotal2,nTotal3,nTotal4,nTotal5
Local aCopyTotal,nLastPos:=-1

   If Len(aDados) <> 0 
	  
	  For i:=1 to len(aDados)

    	if cArea <> aDados[i][1]

           If i<>1 
             nTotal1:=0
             nTotal2:=0
             nTotal4:=0
             nTotal5:=0
             For j:=1 to Len(aSub)
               if (aSub[j][2] = PENDENTES) .or. (aSub[j][2] = ATRASADOS) .or. (aSub[j][2] = DISTR_ATRAS)
                  Loop
               endif                         
               nTotal1:=nTotal1+aSub[j][3]  //Soma das Quantidades
               nTotal2:=nTotal2+aSub[j][4]  //Soma dos Resolvidos           
               if (aSub[j][2] <> PENDENTES) .AND. (aSub[j][2] <> DISTR_ATRAS)   //Retiro do cálculo de atingimento
                  nTotal4 := nTotal4+Val(STRTRAN(aSub[j][5],'%',''))
                  nTotal5 := nTotal5+1
               endif
             next           
            
             nTotal3:= int(nTotal2/nTotal1*100)

             aadd(aSub,{TOTAL,'',Str(nTotal1),Str(nTotal2),Str(nTotal3)+'%'})       
             aadd(aGDPs[nArea][2],aSub)
            endif  

    	   cArea:=aDados[i][1]
    	   cTipo:=aDados[i][2]
  	       aadd(aGDPs,{cArea,{}})
  	       nArea:=Len(aGDPs)       
           aSub:={}        	
        endif      

        if cTipo <> aDados[i][2] .and. i<>1         //Mudou o tipo dentro da área          
           cTipo:=aDados[i][2]
           nTotal1:=0
           nTotal2:=0
           nTotal4:=0
           nTotal5:=0      
           For j:=1 to Len(aSub)
             if (aSub[j][2] = PENDENTES) .or. (aSub[j][2] = ATRASADOS) .or. (aSub[j][2] = DISTR_ATRAS)
                Loop
             endif                                 
             nTotal1:=nTotal1+aSub[j][3]  //Soma das Quantidades
             nTotal2:=nTotal2+aSub[j][4]  //Soma dos Resolvidos           
             if aSub[j][2] <> PENDENTES .and. aSub[j][2] <> DISTR_ATRAS  //Retiro do cálculo de atingimento
                nTotal4 := nTotal4+Val(STRTRAN(aSub[j][5],'%',''))
                nTotal5 := nTotal5+1
             endif
           next
           nTotal3:= Int(nTotal2/nTotal1*100)
           aadd(aSub,{TOTAL,'',Str(nTotal1),Str(nTotal2),Str(nTotal3)+'%'})       
           aadd(aGDPs[nArea][2],aSub)
           aSub:={}     
		endif
        
        cPorcent:=''
        if aDados[i][3] <> PENDENTES .and. aDados[i][3] <> ATRASADOS .and. aDados[i][3] <> DISTR_ATRAS
           if aDados[i][5]<>0
             cPorcent := Str(Int((aDados[i][5]/aDados[i][4])*100))+'%'
           else
             cPorcent := '0%'                     
           endif
        endif      
        
        if len(aSub)>0 
// 	       aadd(aSub,{"",aDados[i][4],aDados[i][5],aDados[i][3],cPorcent})
           aadd(aSub,{"",aDados[i][3],aDados[i][4],aDados[i][5],cPorcent})
 	    else   
           aadd(aSub,{aDados[i][2],aDados[i][3],aDados[i][4],aDados[i][5],cPorcent})        
        endif   
        
      next

      nTotal1:=0
      nTotal2:=0     
      nTotal4:=0
      nTotal5:=0   
      For j:=1 to Len(aSub)
         if (aSub[j][2] = PENDENTES) .or. (aSub[j][2] = ATRASADOS) .or. (aSub[j][2] = DISTR_ATRAS)
            Loop
         endif                            
         nTotal1:=nTotal1+aSub[j][3]  //Soma das Quantidades
         nTotal2:=nTotal2+aSub[j][4]  //Soma dos Resolvidos           
         if aSub[j][2] <> PENDENTES .and. aSub[j][2] <> DISTR_ATRAS  //Retiro do cálculo de atingimento
            nTotal4 := nTotal4+Val(STRTRAN(aSub[j][5],'%',''))
            nTotal5 := nTotal5+1
         endif
      next
      nTotal3:= Int( nTotal2/nTotal1*100 )
      aadd(aSub,{TOTAL,'',Str(nTotal1),Str(nTotal2),Str(nTotal3)+'%'})       
      aadd(aGDPs[nArea][2],aSub)
   endif   
   
   //Coloca os SubTotais logo após os bops com Prazo de Atendimento. Requisição feita depois.
   For i:=1 to Len(aGDPs)
      For j:=1 to Len(aGDPs[i])
         For k:=1 to Len(aGDPs[i][j])
             if j=1 
                loop 
             endif    
             For l:=Len(aGDPs[i][j][k]) to 1 step -1
                if aGDPs[i][j][k][l][1]=TOTAL        
                   aCopyTotal:=aClone(aGDPs[i][j][k][l])  //copio para um array temporário. 
                endif                      

                if aGDPs[i][j][k][l][2]=PENDENTES .or. aGDPs[i][j][k][l][2]=ATRASADOS .or. aGDPs[i][j][k][l][2]=DISTR_ATRAS
                   nLastPos:=l
                   aGDPs[i][j][k][l+1]:=aClone(aGDPs[i][j][k][l])
                endif
             Next l    
             if nLastPos <> -1 
                aGDPs[i][j][k][nLastPos]:=aCopyTotal
             endif  
             nLastPos:=-1       
         Next k        
      Next j           
   Next i
   
Return aGDPs

/*********************************************************************************/
/** Cálculo dos totais gerais                                                   **/
/*********************************************************************************/
Static Function TotalGeral(aDados)
Local i,cTipo,cPrazo,nBops,nResolv,aTotGeral:={},aResult:={}
     
    if Len(aDados) <> 0 
  
      aTotGeral:=aClone(aDados)         
 
      For i:= 1 to Len(aTotGeral)
         aTotGeral[i][1]:=TOTALGERAL
      next i   
    
      aSort(aTotGeral,,,{|x,y| x[1]+x[2]+x[3]<y[1]+y[2]+y[3]}) 
    
      cTipo  :=aTotGeral[1][2]
      cPrazo :=aTotGeral[1][3]
      nBops:=0
      nResolv:=0
      For i:=1 to Len(aTotGeral)
        if cTipo = aTotGeral[i][2] .and. cPrazo =aTotGeral[i][3]
           nBops:=nBops+aTotGeral[i][4]
           nResolv:=nResolv+aTotGeral[i][5]
        else  // Mudou de Tipo e Prazo   
           aadd(aResult,{TOTALGERAL,cTipo,cPrazo,nBops,nResolv})
           cTipo  := aTotGeral[i][2]
           cPrazo := aTotGeral[i][3]
           nBops  := aTotGeral[i][4]
           nResolv:= aTotGeral[i][5]           
        endif
      Next i  
      aadd(aResult,{TOTALGERAL,cTipo,cPrazo,nBops,nResolv})     
    endif
    
Return aResult

/*********************************************************************************/
/** Monta todo o processo de Workflow, finalizando com o envio de emails        **/
/*********************************************************************************/
Static Function BuildWF(aGDPs)
Local oProcess, oHtml, cdata

	oProcess := twfprocess():new()
	oProcess:newtask("Extrato Consolidado de Atendimento ao SLA", "\workflow\wfsla.htm")

	oHtml := oProcess:ohtml 	
	If ! lMensal
   	   cdata := "diário:"+DTOC(ddataref)          
   	else
    	cdata := "mensal:"+MESEXTENSO(ddataref)          
   	endif   
    oHtml:valbyname("pa",cdata)
    oHTML:valbyname("tabela", GeraTabela(aGDPs))
	oProcess:cto := GetMV("MV_WFSLAEXT")
	oProcess:cBcc := AddDomain(GetMV('MV_WFSLABC'),'@microsiga.com.br')
	oProcess:csubject := "EXTRATO CONSOLIDADO DE ATENDIMENTO AO SLA"
	oProcess:start()
	WFSendMail()

Return 


/*Monta a tabela do HTML Dinamicamente*/
Static function GeraTabela( aGDPs )
local n1, n2, n3, n4
local cTag := ""
  
for n1 := 1 to len( aGDPs )
	cTag += BARRA_DIV
	for n2 := 1 to len( aGDPs[n1,2] )
	    if n2<>1   
     	    cTag += BARRA_DIV2	
     	endif    
		for n3 := 1 to len( aGDPs[n1,2,n2] )
			cTag += "<tr height=17 style='height:12.75pt'>"
			cTag += "<td height=17 class=xl"
			if ( n1 == len( aGDPs ) .and. n2 == len( aGDPs[n1,2] ) .and. n3 == len( aGDPs[n1,2,n2] ) )
				cTag += "37 style='height:12.75pt'>&nbsp;</td>"
			else
				cTag += if( n2 == 1 .and. n3 == 1, "27", "30" ) + " style='height:12.75pt'>"
				cTag += if( n2 == 1 .and. n3 == 1, aGDPs[n1,1], "&nbsp;" ) + "</td>"
			end
			for n4 := 1 to 5
				cTag += "<td class=xl"
				if ( n2 == 1 .and. n3 == 1 )
					cTag += if( n4 < 5, "28", "29" )
				elseif ( n3 < len( aGDPs[n1,2,n2] ) )
					cTag += if( n4 < 5, "24", "31" )
				else
					if( n1 == len( aGDPs ) .and. n2 == len( aGDPs[n1,2] ) .and. n3 == len( aGDPs[n1,2,n2] ) )
						if ( n4 == 1 )
							cTag += "38"
						else
							cTag += if( n4 < 5, "39", "40" )
						end
					else
						if ( n4 == 1 )
							cTag += "24"
						else
							cTag += if( n4 < 5, "24", "31" )
						end
					end
				end
				iif(n4==1,cTag += " align=left x:num>",cTag += " align=right x:num>")
				if empty( AsString( aGDPs[n1,2,n2,n3,n4] ) )
					cTag += "&nbsp;"
				else 
				    if AsString( aGDPs[n1,2,n2,n3,n4] ) = DISTR
					   cTag += Substr(AsString( aGDPs[n1,2,n2,n3,n4] ),2,Len(AsString( aGDPs[n1,2,n2,n3,n4] )))
					else                                       
  					   cTag += AsString( aGDPs[n1,2,n2,n3,n4] )
  					endif   
				end
				cTag += if( n4 == 5, "<", "<" ) + "/td>"
			next
		next
	next
next
return cTag


Static Function Console(_ctxt,_cArq)
Local nHdl2,_cLogBody

  if _ctxt == NIL
     _ctxt := 'nulo'
  endif
  
  if _cArq == NIL
     _cArq := 'WFSLAEXTRATO.log'
  endif

  nHdl2:= FOPEN("\workflow\"+_cArq,2)
  IIF(nHdl2 > 0,,nHdl2:=MSFCREATE("\workflow\"+_cArq,0))
  fseek(nHdl2,0,2)
  _cLogBody := DTOC(ddatabase) +" @ "+ time() +" "+ _cTxt + chr(13) + chr(10)
  Fwrite(nHdl2,_cLogBody,len(_cLogBody))
  FCLOSE(nHdl2)
Return

/*Adiciona o dominio nos emails do parâmetro MV_WFSLAC, devido ao tamanho do X6_CONTEUD */
Static Function AddDomain(cLista,cDomain)
Local i, aLista:={}, cRet:=''
  aLista := strtokarr(cLista, ";")   
 For i:=1 to Len(aLista)
    cRet:=cRet+aLista[i]+cDomain+';'    
  Next                         
  cRet:=Substr(cRet,1,Len(cRet)-1)
Return cRet


             
/**********************************************************************************/
/* Função de chamada da função através do scheduler								  */
/**********************************************************************************/
User Function RUNWFSLA   //Diaria
//  U_WFSLA2({'00','01',MSDATE(),.F.})
  U_WFSLA2({'99','01',CTOD("07/31/2006"),.F.})  
Return

User Function WFSLAMES  //Mensal
  U_WFSLA2({'00','01',MSDATE(),.T.})
//  U_WFSLA2({'99','01',CTOD("07/01/2006"),.T.})  
Return

User Function WFSLA2(aParams)
   U_WFSLAExtra(aParams[1],aParams[2],aParams[3],aParams[4])
Return 

