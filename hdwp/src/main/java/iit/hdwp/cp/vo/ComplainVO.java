package iit.hdwp.cp.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class ComplainVO extends CommonVO {
	private Integer complainIdx;
    private String brofc           ; /* 점                       VARCHAR2(20)   */
    private String brofcNm           ; /* 점                       VARCHAR2(20)   */
    private String reqDeptCd       ; /* 의뢰부서                 VARCHAR2(20)   */
    private String reqDeptNm       ; /* 의뢰명 */
    private String reqUserId       ; /* 의뢰자ID_사번            VARCHAR2(20)   */
    private String reqUserNm       ; /* 의뢰자ID_사번 */
    private String complainDt      ; /* 컴플레인일자             VARCHAR2(10)   */
    private Integer   brandMstCd   ; /* 브랜드마스터코드         NUMBER(22)     */
    private String brandNm   ; /* 브랜드 명 */
    private String prdlstNm        ; /* 품목명                   VARCHAR2(200)  */
    private String content         ; /* 컴플레인내용             VARCHAR2(1000) */

    private List<ComplainChkVO> checkList;

    /** 검색조건*/
    private String complainDtStr      ; /* 컴플레인일자             VARCHAR2(10)   */
    private String complainDtEnd      ; /* 컴플레인일자             VARCHAR2(10)   */
    private String choice;
    private String choiceTx;
    private String complainOcrDt;
    private String prdtBuyDt;
    private String forText;
    private String complainEtcNm;

    /** 집계*/
    private String codeName;
    private String cdt01, cdt02, cdt03, cdt04, cdt05, cdt06, cdt07, cdt08, cdt09, cdt10, cdt11, cdt12, year;

    private String badmatOccrDt, comCdNo, comCdNm, itemNm, sysim, bizplcCd, bizplcNm,symdm;
    private String createDate,wiz,utItemNm,utItemCd,supplNm,supplCd,wizDtStr,wizDtEnd,badmatNm;

	/**
	 * @return the complainEtcNm
	 */
	public String getComplainEtcNm() {
		return complainEtcNm;
	}
	/**
	 * @param complainEtcNm the complainEtcNm to set
	 */
	public void setComplainEtcNm(String complainEtcNm) {
		this.complainEtcNm = complainEtcNm;
	}
	/**
	 * @return the forText
	 */
	public String getForText() {
		return forText;
	}
	/**
	 * @param forText the forText to set
	 */
	public void setForText(String forText) {
		this.forText = forText;
	}
	/**
	 * @return the complainOcrDt
	 */
	public String getComplainOcrDt() {
		return complainOcrDt;
	}
	/**
	 * @param complainOcrDt the complainOcrDt to set
	 */
	public void setComplainOcrDt(String complainOcrDt) {
		this.complainOcrDt = complainOcrDt;
	}
	/**
	 * @return the prdtBuyDt
	 */
	public String getPrdtBuyDt() {
		return prdtBuyDt;
	}
	/**
	 * @param prdtBuyDt the prdtBuyDt to set
	 */
	public void setPrdtBuyDt(String prdtBuyDt) {
		this.prdtBuyDt = prdtBuyDt;
	}
	/**
	 * @return the year
	 */
	public String getYear() {
		return year;
	}
	/**
	 * @param year the year to set
	 */
	public void setYear(String year) {
		this.year = year;
	}
	/**
	 * @return the codeName
	 */
	public String getCodeName() {
		return codeName;
	}
	/**
	 * @param codeName the codeName to set
	 */
	public void setCodeName(String codeName) {
		this.codeName = codeName;
	}
	/**
	 * @return the cdt01
	 */
	public String getCdt01() {
		return cdt01;
	}
	/**
	 * @param cdt01 the cdt01 to set
	 */
	public void setCdt01(String cdt01) {
		this.cdt01 = cdt01;
	}
	/**
	 * @return the cdt02
	 */
	public String getCdt02() {
		return cdt02;
	}
	/**
	 * @param cdt02 the cdt02 to set
	 */
	public void setCdt02(String cdt02) {
		this.cdt02 = cdt02;
	}
	/**
	 * @return the cdt03
	 */
	public String getCdt03() {
		return cdt03;
	}
	/**
	 * @param cdt03 the cdt03 to set
	 */
	public void setCdt03(String cdt03) {
		this.cdt03 = cdt03;
	}
	/**
	 * @return the cdt04
	 */
	public String getCdt04() {
		return cdt04;
	}
	/**
	 * @param cdt04 the cdt04 to set
	 */
	public void setCdt04(String cdt04) {
		this.cdt04 = cdt04;
	}
	/**
	 * @return the cdt05
	 */
	public String getCdt05() {
		return cdt05;
	}
	/**
	 * @param cdt05 the cdt05 to set
	 */
	public void setCdt05(String cdt05) {
		this.cdt05 = cdt05;
	}
	/**
	 * @return the cdt06
	 */
	public String getCdt06() {
		return cdt06;
	}
	/**
	 * @param cdt06 the cdt06 to set
	 */
	public void setCdt06(String cdt06) {
		this.cdt06 = cdt06;
	}
	/**
	 * @return the cdt07
	 */
	public String getCdt07() {
		return cdt07;
	}
	/**
	 * @param cdt07 the cdt07 to set
	 */
	public void setCdt07(String cdt07) {
		this.cdt07 = cdt07;
	}
	/**
	 * @return the cdt08
	 */
	public String getCdt08() {
		return cdt08;
	}
	/**
	 * @param cdt08 the cdt08 to set
	 */
	public void setCdt08(String cdt08) {
		this.cdt08 = cdt08;
	}
	/**
	 * @return the cdt09
	 */
	public String getCdt09() {
		return cdt09;
	}
	/**
	 * @param cdt09 the cdt09 to set
	 */
	public void setCdt09(String cdt09) {
		this.cdt09 = cdt09;
	}
	/**
	 * @return the cdt10
	 */
	public String getCdt10() {
		return cdt10;
	}
	/**
	 * @param cdt10 the cdt10 to set
	 */
	public void setCdt10(String cdt10) {
		this.cdt10 = cdt10;
	}
	/**
	 * @return the cdt11
	 */
	public String getCdt11() {
		return cdt11;
	}
	/**
	 * @param cdt11 the cdt11 to set
	 */
	public void setCdt11(String cdt11) {
		this.cdt11 = cdt11;
	}
	/**
	 * @return the cdt12
	 */
	public String getCdt12() {
		return cdt12;
	}
	/**
	 * @param cdt12 the cdt12 to set
	 */
	public void setCdt12(String cdt12) {
		this.cdt12 = cdt12;
	}
	/**
	 * @return the brofcNm
	 */
	public String getBrofcNm() {
		return brofcNm;
	}
	/**
	 * @param brofcNm the brofcNm to set
	 */
	public void setBrofcNm(String brofcNm) {
		this.brofcNm = brofcNm;
	}
	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}
	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
	}
	/**
	 * @return the reqDeptCd
	 */
	public String getReqDeptCd() {
		return reqDeptCd;
	}
	/**
	 * @param reqDeptCd the reqDeptCd to set
	 */
	public void setReqDeptCd(String reqDeptCd) {
		this.reqDeptCd = reqDeptCd;
	}
	/**
	 * @return the reqDeptNm
	 */
	public String getReqDeptNm() {
		return reqDeptNm;
	}
	/**
	 * @param reqDeptNm the reqDeptNm to set
	 */
	public void setReqDeptNm(String reqDeptNm) {
		this.reqDeptNm = reqDeptNm;
	}
	/**
	 * @return the reqUserId
	 */
	public String getReqUserId() {
		return reqUserId;
	}
	/**
	 * @param reqUserId the reqUserId to set
	 */
	public void setReqUserId(String reqUserId) {
		this.reqUserId = reqUserId;
	}
	/**
	 * @return the reqUserNm
	 */
	public String getReqUserNm() {
		return reqUserNm;
	}
	/**
	 * @param reqUserNm the reqUserNm to set
	 */
	public void setReqUserNm(String reqUserNm) {
		this.reqUserNm = reqUserNm;
	}
	/**
	 * @return the complainDt
	 */
	public String getComplainDt() {
		return complainDt;
	}
	/**
	 * @param complainDt the complainDt to set
	 */
	public void setComplainDt(String complainDt) {
		this.complainDt = complainDt;
	}
	/**
	 * @return the brandMstCd
	 */
	public Integer getBrandMstCd() {
		return brandMstCd;
	}
	/**
	 * @param brandMstCd the brandMstCd to set
	 */
	public void setBrandMstCd(Integer brandMstCd) {
		this.brandMstCd = brandMstCd;
	}
	/**
	 * @return the prdlstNm
	 */
	public String getPrdlstNm() {
		return prdlstNm;
	}
	/**
	 * @param prdlstNm the prdlstNm to set
	 */
	public void setPrdlstNm(String prdlstNm) {
		this.prdlstNm = prdlstNm;
	}
	/**
	 * @return the content
	 */
	public String getContent() {
		return content;
	}
	/**
	 * @param content the content to set
	 */
	public void setContent(String content) {
		this.content = content;
	}
	/**
	 * @return the brandNm
	 */
	public String getBrandNm() {
		return brandNm;
	}
	/**
	 * @param brandNm the brandNm to set
	 */
	public void setBrandNm(String brandNm) {
		this.brandNm = brandNm;
	}
	/**
	 * @return the complainDtStr
	 */
	public String getComplainDtStr() {
		return complainDtStr;
	}
	/**
	 * @param complainDtStr the complainDtStr to set
	 */
	public void setComplainDtStr(String complainDtStr) {
		this.complainDtStr = complainDtStr;
	}
	/**
	 * @return the complainDtEnd
	 */
	public String getComplainDtEnd() {
		return complainDtEnd;
	}
	/**
	 * @param complainDtEnd the complainDtEnd to set
	 */
	public void setComplainDtEnd(String complainDtEnd) {
		this.complainDtEnd = complainDtEnd;
	}
	/**
	 * @return the complainIdx
	 */
	public Integer getComplainIdx() {
		return complainIdx;
	}
	/**
	 * @param complainIdx the complainIdx to set
	 */
	public void setComplainIdx(Integer complainIdx) {
		this.complainIdx = complainIdx;
	}
	/**
	 * @return the checkList
	 */
	public List<ComplainChkVO> getCheckList() {
		return checkList;
	}
	/**
	 * @param checkList the checkList to set
	 */
	public void setCheckList(List<ComplainChkVO> checkList) {
		this.checkList = checkList;
	}
	/**
	 * @return the choice
	 */
	public String getChoice() {
		return choice;
	}
	/**
	 * @param choice the choice to set
	 */
	public void setChoice(String choice) {
		this.choice = choice;
	}
	/**
	 * @return the choiceTx
	 */
	public String getChoiceTx() {
		return choiceTx;
	}
	/**
	 * @param choiceTx the choiceTx to set
	 */
	public void setChoiceTx(String choiceTx) {
		this.choiceTx = choiceTx;
	}
	/**
	 * @return the badmatOccrDt
	 */
	public String getBadmatOccrDt() {
		return badmatOccrDt;
	}
	/**
	 * @param badmatOccrDt the badmatOccrDt to set
	 */
	public void setBadmatOccrDt(String badmatOccrDt) {
		this.badmatOccrDt = badmatOccrDt;
	}
	/**
	 * @return the comCdNo
	 */
	public String getComCdNo() {
		return comCdNo;
	}
	/**
	 * @param comCdNo the comCdNo to set
	 */
	public void setComCdNo(String comCdNo) {
		this.comCdNo = comCdNo;
	}
	/**
	 * @return the comCdNm
	 */
	public String getComCdNm() {
		return comCdNm;
	}
	/**
	 * @param comCdNm the comCdNm to set
	 */
	public void setComCdNm(String comCdNm) {
		this.comCdNm = comCdNm;
	}
	/**
	 * @return the itemNm
	 */
	public String getItemNm() {
		return itemNm;
	}
	/**
	 * @param itemNm the itemNm to set
	 */
	public void setItemNm(String itemNm) {
		this.itemNm = itemNm;
	}
	/**
	 * @return the sysim
	 */
	public String getSysim() {
		return sysim;
	}
	/**
	 * @param sysim the sysim to set
	 */
	public void setSysim(String sysim) {
		this.sysim = sysim;
	}
	/**
	 * @return the bizplcCd
	 */
	public String getBizplcCd() {
		return bizplcCd;
	}
	/**
	 * @param bizplcCd the bizplcCd to set
	 */
	public void setBizplcCd(String bizplcCd) {
		this.bizplcCd = bizplcCd;
	}
	/**
	 * @return the bizplcNm
	 */
	public String getBizplcNm() {
		return bizplcNm;
	}
	/**
	 * @param bizplcNm the bizplcNm to set
	 */
	public void setBizplcNm(String bizplcNm) {
		this.bizplcNm = bizplcNm;
	}
	/**
	 * @return the symdm
	 */
	public String getSymdm() {
		return symdm;
	}
	/**
	 * @param symdm the symdm to set
	 */
	public void setSymdm(String symdm) {
		this.symdm = symdm;
	}
	/**
	 * @return the createDate
	 */
	public String getCreateDate() {
		return createDate;
	}
	/**
	 * @param createDate the createDate to set
	 */
	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}
	/**
	 * @return the wiz
	 */
	public String getWiz() {
		return wiz;
	}
	/**
	 * @param wiz the wiz to set
	 */
	public void setWiz(String wiz) {
		this.wiz = wiz;
	}
	/**
	 * @return the utItemNm
	 */
	public String getUtItemNm() {
		return utItemNm;
	}
	/**
	 * @param utItemNm the utItemNm to set
	 */
	public void setUtItemNm(String utItemNm) {
		this.utItemNm = utItemNm;
	}
	/**
	 * @return the utItemCd
	 */
	public String getUtItemCd() {
		return utItemCd;
	}
	/**
	 * @param utItemCd the utItemCd to set
	 */
	public void setUtItemCd(String utItemCd) {
		this.utItemCd = utItemCd;
	}
	/**
	 * @return the supplNm
	 */
	public String getSupplNm() {
		return supplNm;
	}
	/**
	 * @param supplNm the supplNm to set
	 */
	public void setSupplNm(String supplNm) {
		this.supplNm = supplNm;
	}
	/**
	 * @return the supplCd
	 */
	public String getSupplCd() {
		return supplCd;
	}
	/**
	 * @param supplCd the supplCd to set
	 */
	public void setSupplCd(String supplCd) {
		this.supplCd = supplCd;
	}
	/**
	 * @return the wizDtStr
	 */
	public String getWizDtStr() {
		return wizDtStr;
	}
	/**
	 * @param wizDtStr the wizDtStr to set
	 */
	public void setWizDtStr(String wizDtStr) {
		this.wizDtStr = wizDtStr;
	}
	/**
	 * @return the wizDtEnd
	 */
	public String getWizDtEnd() {
		return wizDtEnd;
	}
	/**
	 * @param wizDtEnd the wizDtEnd to set
	 */
	public void setWizDtEnd(String wizDtEnd) {
		this.wizDtEnd = wizDtEnd;
	}
	/**
	 * @return the badmatNm
	 */
	public String getBadmatNm() {
		return badmatNm;
	}
	/**
	 * @param badmatNm the badmatNm to set
	 */
	public void setBadmatNm(String badmatNm) {
		this.badmatNm = badmatNm;
	}


}
