package iit.hdwp.lm.vo;

import java.util.List;

import iit.hdwp.cm.vo.CodeVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class LM01VO extends CodeVO{
	private String labelReqIdx, reqDt, reqDeptCd, reqUserId, exmntVal, exmntDt, exmntId, subject;
	private String produtNm, entpNm, reqPrdlstCd, reqPrdlstNm, reqSe, reqState, productNote, fileId;
	private String labelCd;

	//MST
	private String labelTy, labelDesc, delYn;
	private String labelIemSeq, iemNm, printty, piam, essntlYn, iemCeck, etc, useAt;
	private String iemJdgSeY, iemJdgSeN, iemJdgSe, labelOrder;

	private String saveType, jdgSe;

	private String jdgNm, reqStateNm, reqDeptNm, reqUserNm, exmntUserNm;

	//search
	private String selected, selectedVal;
	private String searchReqDt1, searchReqDt2;
	private String searchExmntDt1, searchExmntDt2;
	private String searchReqDtDl1, searchReqDtDl2;


	//save
	private List<LM01VO> addGridList;
	private List<LM01VO> updateGridList;
	private List<LM01VO> delGridList;

	//식약처 유형
	private String hrnkPrdlstCd, prdlstSe, prdlstNm, prdlstCd;

	private String reqDtDl;

	private String reviewYn;

	private String reviewDetail;

	private String iemDiv;

	private String smsId;

	/**
	 * @return the smsId
	 */
	public String getSmsId() {
		return smsId;
	}
	/**
	 * @param smsId the smsId to set
	 */
	public void setSmsId(String smsId) {
		this.smsId = smsId;
	}
	/**
	 * @return the reviewDetail
	 */
	public String getReviewDetail() {
		return reviewDetail;
	}
	/**
	 * @param reviewDetail the reviewDetail to set
	 */
	public void setReviewDetail(String reviewDetail) {
		this.reviewDetail = reviewDetail;
	}
	/**
	 * @return the iemDiv
	 */
	public String getIemDiv() {
		return iemDiv;
	}
	/**
	 * @param iemDiv the iemDiv to set
	 */
	public void setIemDiv(String iemDiv) {
		this.iemDiv = iemDiv;
	}
	/**
	 * @return the searchReqDtDl1
	 */
	public String getSearchReqDtDl1() {
		return searchReqDtDl1;
	}
	/**
	 * @param searchReqDtDl1 the searchReqDtDl1 to set
	 */
	public void setSearchReqDtDl1(String searchReqDtDl1) {
		this.searchReqDtDl1 = searchReqDtDl1;
	}
	/**
	 * @return the searchReqDtDl2
	 */
	public String getSearchReqDtDl2() {
		return searchReqDtDl2;
	}
	/**
	 * @param searchReqDtDl2 the searchReqDtDl2 to set
	 */
	public void setSearchReqDtDl2(String searchReqDtDl2) {
		this.searchReqDtDl2 = searchReqDtDl2;
	}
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
	 * @return the productNote
	 */
	public String getProductNote() {
		return productNote;
	}
	/**
	 * @param productNote the productNote to set
	 */
	public void setProductNote(String productNote) {
		this.productNote = productNote;
	}
	/**
	 * @return the reviewDivYn
	 */
	public String getReviewYn() {
		return reviewYn;
	}
	/**
	 * @param reviewYn the reviewYn to set
	 */
	public void setReviewYn(String reviewYn) {
		this.reviewYn = reviewYn;
	}
	/**
	 * @return the labelOrder
	 */
	public String getLabelOrder() {
		return labelOrder;
	}
	/**
	 * @param labelOrder the labelOrder to set
	 */
	public void setLabelOrder(String labelOrder) {
		this.labelOrder = labelOrder;
	}
	/**
	 * @return the hrnkPrdlstCd
	 */
	public String getHrnkPrdlstCd() {
		return hrnkPrdlstCd;
	}
	/**
	 * @param hrnkPrdlstCd the hrnkPrdlstCd to set
	 */
	public void setHrnkPrdlstCd(String hrnkPrdlstCd) {
		this.hrnkPrdlstCd = hrnkPrdlstCd;
	}
	/**
	 * @return the prdlstSe
	 */
	public String getPrdlstSe() {
		return prdlstSe;
	}
	/**
	 * @param prdlstSe the prdlstSe to set
	 */
	public void setPrdlstSe(String prdlstSe) {
		this.prdlstSe = prdlstSe;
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
	 * @return the prdlstCd
	 */
	public String getPrdlstCd() {
		return prdlstCd;
	}
	/**
	 * @param prdlstCd the prdlstCd to set
	 */
	public void setPrdlstCd(String prdlstCd) {
		this.prdlstCd = prdlstCd;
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
	public List<LM01VO> getAddGridList() {
		return addGridList;
	}
	/**
	 * @param addGridList the addGridList to set
	 */
	public void setAddGridList(List<LM01VO> addGridList) {
		this.addGridList = addGridList;
	}
	/**
	 * @return the updateGridList
	 */
	public List<LM01VO> getUpdateGridList() {
		return updateGridList;
	}
	/**
	 * @param updateGridList the updateGridList to set
	 */
	public void setUpdateGridList(List<LM01VO> updateGridList) {
		this.updateGridList = updateGridList;
	}
	/**
	 * @return the delGridList
	 */
	public List<LM01VO> getDelGridList() {
		return delGridList;
	}
	/**
	 * @param delGridList the delGridList to set
	 */
	public void setDelGridList(List<LM01VO> delGridList) {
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
	 * @return the reqPrdlstNm
	 */
	public String getReqPrdlstNm() {
		return reqPrdlstNm;
	}
	/**
	 * @param reqPrdlstNm the reqPrdlstNm to set
	 */
	public void setReqPrdlstNm(String reqPrdlstNm) {
		this.reqPrdlstNm = reqPrdlstNm;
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
	/**
	 * @return the subject
	 */
	public String getSubject() {
		return subject;
	}
	/**
	 * @param subject the subject to set
	 */
	public void setSubject(String subject) {
		this.subject = subject;
	}
	/**
	 * @return the reqDtDl
	 */
	public String getReqDtDl() {
		return reqDtDl;
	}
	/**
	 * @param reqDtDl the reqDtDl to set
	 */
	public void setReqDtDl(String reqDtDl) {
		this.reqDtDl = reqDtDl;
	}


}
