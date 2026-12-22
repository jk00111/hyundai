package iit.hdLims.ar.vo;

import java.util.List;

import iit.hdLims.cm.vo.CodeVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class ArLabelVO extends CodeVO{
	private String labelReqIdx, reqDt, reqDeptCd, reqUserId, exmntVal, exmntDt, exmntId;
	private String produtNm, entpNm, reqPrdlstCd, reqSe, reqState;
	private String labelCd, reqPrdLstCd, reqPrdLstNm;

	//MST
	private String labelTy, labelDesc, delYn;
	private String labelIemSeq, iemNm, printty, piam, essntlYn, iemCeck, etc, useAt;
	private String iemJdgSeY, iemJdgSeN, iemJdgSe;

	private String saveType, jdgSe;

	private String jdgNm, reqStateNm, reqDeptNm, reqUserNm, exmntUserNm;

	//search
	private String selected, selectedVal;
	private String searchReqDt1, searchReqDt2;
	private String searchExmntDt1, searchExmntDt2;
	private String sessionId;
	private String fileId;

	//save
	private List<ArLabelVO> addGridList;
	private List<ArLabelVO> updateGridList;
	private List<ArLabelVO> delGridList;
	
	 private List<ArSmpVO> smpLst;         /* 시료목록 */
	 
	 
	 
	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}
	/**
	 * @return the sessionId
	 */
	public String getSessionId() {
		return sessionId;
	}
	/**
	 * @param sessionId the sessionId to set
	 */
	public void setSessionId(String sessionId) {
		this.sessionId = sessionId;
	}
	/**
	 * @return the smpLst
	 */
	public List<ArSmpVO> getSmpLst() {
		return smpLst;
	}
	/**
	 * @param smpLst the smpLst to set
	 */
	public void setSmpLst(List<ArSmpVO> smpLst) {
		this.smpLst = smpLst;
	}
	/**
	 * @return the labelIemSeq
	 */
	public String getLabelIemSeq() {
		return labelIemSeq;
	}
	/**
	 * @param labelIemSeq the labelIemSeq to set
	 */
	public void setLabelIemSeq(String labelIemSeq) {
		this.labelIemSeq = labelIemSeq;
	}
	/**
	 * @return the iemJdgSeY
	 */
	public String getIemJdgSeY() {
		return iemJdgSeY;
	}
	/**
	 * @param iemJdgSeY the iemJdgSeY to set
	 */
	public void setIemJdgSeY(String iemJdgSeY) {
		this.iemJdgSeY = iemJdgSeY;
	}
	/**
	 * @return the iemJdgSeN
	 */
	public String getIemJdgSeN() {
		return iemJdgSeN;
	}
	/**
	 * @param iemJdgSeN the iemJdgSeN to set
	 */
	public void setIemJdgSeN(String iemJdgSeN) {
		this.iemJdgSeN = iemJdgSeN;
	}
	/**
	 * @return the iemJdgSe
	 */
	public String getIemJdgSe() {
		return iemJdgSe;
	}
	/**
	 * @param iemJdgSe the iemJdgSe to set
	 */
	public void setIemJdgSe(String iemJdgSe) {
		this.iemJdgSe = iemJdgSe;
	}
	/**
	 * @return the iemNm
	 */
	public String getIemNm() {
		return iemNm;
	}
	/**
	 * @param iemNm the iemNm to set
	 */
	public void setIemNm(String iemNm) {
		this.iemNm = iemNm;
	}
	/**
	 * @return the printty
	 */
	public String getPrintty() {
		return printty;
	}
	/**
	 * @param printty the printty to set
	 */
	public void setPrintty(String printty) {
		this.printty = printty;
	}
	/**
	 * @return the piam
	 */
	public String getPiam() {
		return piam;
	}
	/**
	 * @param piam the piam to set
	 */
	public void setPiam(String piam) {
		this.piam = piam;
	}
	/**
	 * @return the essntlYn
	 */
	public String getEssntlYn() {
		return essntlYn;
	}
	/**
	 * @param essntlYn the essntlYn to set
	 */
	public void setEssntlYn(String essntlYn) {
		this.essntlYn = essntlYn;
	}
	/**
	 * @return the iemCeck
	 */
	public String getIemCeck() {
		return iemCeck;
	}
	/**
	 * @param iemCeck the iemCeck to set
	 */
	public void setIemCeck(String iemCeck) {
		this.iemCeck = iemCeck;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}
	/**
	 * @return the useAt
	 */
	public String getUseAt() {
		return useAt;
	}
	/**
	 * @param useAt the useAt to set
	 */
	public void setUseAt(String useAt) {
		this.useAt = useAt;
	}
	/**
	 * @return the addGridList
	 */
	public List<ArLabelVO> getAddGridList() {
		return addGridList;
	}
	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<ArLabelVO> addGridList) {
		this.addGridList = addGridList;
	}
	/**
	 * @return the updateGridList
	 */
	public List<ArLabelVO> getUpdateGridList() {
		return updateGridList;
	}
	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<ArLabelVO> updateGridList) {
		this.updateGridList = updateGridList;
	}
	/**
	 * @return the delGridList
	 */
	public List<ArLabelVO> getDelGridList() {
		return delGridList;
	}
	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<ArLabelVO> delGridList) {
		this.delGridList = delGridList;
	}
	/**
	 * @return the labelTy
	 */
	public String getLabelTy() {
		return labelTy;
	}
	/**
	 * @param labelTy the labelTy to set
	 */
	public void setLabelTy(String labelTy) {
		this.labelTy = labelTy;
	}
	/**
	 * @return the labelDesc
	 */
	public String getLabelDesc() {
		return labelDesc;
	}
	/**
	 * @param labelDesc the labelDesc to set
	 */
	public void setLabelDesc(String labelDesc) {
		this.labelDesc = labelDesc;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
	}
	/**
	 * @return the reqPrdLstCd
	 */
	public String getReqPrdLstCd() {
		return reqPrdLstCd;
	}
	/**
	 * @param reqPrdLstCd the reqPrdLstCd to set
	 */
	public void setReqPrdLstCd(String reqPrdLstCd) {
		this.reqPrdLstCd = reqPrdLstCd;
	}
	/**
	 * @return the reqPrdLstNm
	 */
	public String getReqPrdLstNm() {
		return reqPrdLstNm;
	}
	/**
	 * @param reqPrdLstNm the reqPrdLstNm to set
	 */
	public void setReqPrdLstNm(String reqPrdLstNm) {
		this.reqPrdLstNm = reqPrdLstNm;
	}
	/**
	 * @return the labelCd
	 */
	public String getLabelCd() {
		return labelCd;
	}
	/**
	 * @param labelCd the labelCd to set
	 */
	public void setLabelCd(String labelCd) {
		this.labelCd = labelCd;
	}
	/**
	 * @return the exmntDt
	 */
	public String getExmntDt() {
		return exmntDt;
	}
	/**
	 * @param exmntDt the exmntDt to set
	 */
	public void setExmntDt(String exmntDt) {
		this.exmntDt = exmntDt;
	}
	/**
	 * @return the exmntId
	 */
	public String getExmntId() {
		return exmntId;
	}
	/**
	 * @param exmntId the exmntId to set
	 */
	public void setExmntId(String exmntId) {
		this.exmntId = exmntId;
	}
	/**
	 * @return the exmntUserNm
	 */
	public String getExmntUserNm() {
		return exmntUserNm;
	}
	/**
	 * @param exmntUserNm the exmntUserNm to set
	 */
	public void setExmntUserNm(String exmntUserNm) {
		this.exmntUserNm = exmntUserNm;
	}
	/**
	 * @return the exmntVal
	 */
	public String getExmntVal() {
		return exmntVal;
	}
	/**
	 * @param exmntVal the exmntVal to set
	 */
	public void setExmntVal(String exmntVal) {
		this.exmntVal = exmntVal;
	}
	/**
	 * @return the selected
	 */
	public String getSelected() {
		return selected;
	}
	/**
	 * @param selected the selected to set
	 */
	public void setSelected(String selected) {
		this.selected = selected;
	}
	/**
	 * @return the selectedVal
	 */
	public String getSelectedVal() {
		return selectedVal;
	}
	/**
	 * @param selectedVal the selectedVal to set
	 */
	public void setSelectedVal(String selectedVal) {
		this.selectedVal = selectedVal;
	}
	/**
	 * @return the searchReqDt1
	 */
	public String getSearchReqDt1() {
		return searchReqDt1;
	}
	/**
	 * @param searchReqDt1 the searchReqDt1 to set
	 */
	public void setSearchReqDt1(String searchReqDt1) {
		this.searchReqDt1 = searchReqDt1;
	}
	/**
	 * @return the searchReqDt2
	 */
	public String getSearchReqDt2() {
		return searchReqDt2;
	}
	/**
	 * @param searchReqDt2 the searchReqDt2 to set
	 */
	public void setSearchReqDt2(String searchReqDt2) {
		this.searchReqDt2 = searchReqDt2;
	}
	/**
	 * @return the searchExmntDt1
	 */
	public String getSearchExmntDt1() {
		return searchExmntDt1;
	}
	/**
	 * @param searchExmntDt1 the searchExmntDt1 to set
	 */
	public void setSearchExmntDt1(String searchExmntDt1) {
		this.searchExmntDt1 = searchExmntDt1;
	}
	/**
	 * @return the searchExmntDt2
	 */
	public String getSearchExmntDt2() {
		return searchExmntDt2;
	}
	/**
	 * @param searchExmntDt2 the searchExmntDt2 to set
	 */
	public void setSearchExmntDt2(String searchExmntDt2) {
		this.searchExmntDt2 = searchExmntDt2;
	}
	/**
	 * @return the jdgNm
	 */
	public String getJdgNm() {
		return jdgNm;
	}
	/**
	 * @param jdgNm the jdgNm to set
	 */
	public void setJdgNm(String jdgNm) {
		this.jdgNm = jdgNm;
	}
	/**
	 * @return the reqStateNm
	 */
	public String getReqStateNm() {
		return reqStateNm;
	}
	/**
	 * @param reqStateNm the reqStateNm to set
	 */
	public void setReqStateNm(String reqStateNm) {
		this.reqStateNm = reqStateNm;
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
	 * @return the jdgSe
	 */
	public String getJdgSe() {
		return jdgSe;
	}
	/**
	 * @param jdgSe the jdgSe to set
	 */
	public void setJdgSe(String jdgSe) {
		this.jdgSe = jdgSe;
	}
	/**
	 * @return the reqState
	 */
	public String getReqState() {
		return reqState;
	}
	/**
	 * @param reqState the reqState to set
	 */
	public void setReqState(String reqState) {
		this.reqState = reqState;
	}
	/**
	 * @return the labelReqIdx
	 */
	public String getLabelReqIdx() {
		return labelReqIdx;
	}
	/**
	 * @param labelReqIdx the labelReqIdx to set
	 */
	public void setLabelReqIdx(String labelReqIdx) {
		this.labelReqIdx = labelReqIdx;
	}
	/**
	 * @return the reqDt
	 */
	public String getReqDt() {
		return reqDt;
	}
	/**
	 * @param reqDt the reqDt to set
	 */
	public void setReqDt(String reqDt) {
		this.reqDt = reqDt;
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
	 * @return the produtNm
	 */
	public String getProdutNm() {
		return produtNm;
	}
	/**
	 * @param produtNm the produtNm to set
	 */
	public void setProdutNm(String produtNm) {
		this.produtNm = produtNm;
	}
	/**
	 * @return the entpNm
	 */
	public String getEntpNm() {
		return entpNm;
	}
	/**
	 * @param entpNm the entpNm to set
	 */
	public void setEntpNm(String entpNm) {
		this.entpNm = entpNm;
	}
	/**
	 * @return the reqPrdlstCd
	 */
	public String getReqPrdlstCd() {
		return reqPrdlstCd;
	}
	/**
	 * @param reqPrdlstCd the reqPrdlstCd to set
	 */
	public void setReqPrdlstCd(String reqPrdlstCd) {
		this.reqPrdlstCd = reqPrdlstCd;
	}
	/**
	 * @return the reqSe
	 */
	public String getReqSe() {
		return reqSe;
	}
	/**
	 * @param reqSe the reqSe to set
	 */
	public void setReqSe(String reqSe) {
		this.reqSe = reqSe;
	}
	/**
	 * @return the saveType
	 */
	public String getSaveType() {
		return saveType;
	}
	/**
	 * @param saveType the saveType to set
	 */
	public void setSaveType(String saveType) {
		this.saveType = saveType;
	}
}
