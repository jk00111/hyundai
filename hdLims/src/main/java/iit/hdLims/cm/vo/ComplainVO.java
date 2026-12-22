package iit.hdLims.cm.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdLims.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class ComplainVO extends CommonVO {
	private Integer complainIdx;
    private String brofc           ; /* 점                       VARCHAR2(20)   */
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

}
