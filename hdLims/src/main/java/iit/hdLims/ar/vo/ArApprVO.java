package iit.hdLims.ar.vo;

import iit.hdLims.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

/*
 * 실험결과 vo
 * */
@JsonIgnoreProperties(ignoreUnknown=true)
public class ArApprVO extends CommonVO{

	private String reqNo;
	private Integer apprId;
	private Integer apprSeq;
	private Integer apprNo;
	private String apprUserId;
	private String  apprUserNm;
	private String substId;
	private String apprDt;
	private String prosState;
	private String prosStateNm;
	private String substNm;
	private String rsfcSe;
	private String rsfcSeNm;
	private Integer apprDegree;

	private List<ArApprVO> list;

	/**
	 * @return the apprId
	 */
	public Integer getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(Integer apprId) {
		this.apprId = apprId;
	}
	/**
	 * @return the apprSeq
	 */
	public Integer getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(Integer apprSeq) {
		this.apprSeq = apprSeq;
	}
	/**
	 * @return the apprNo
	 */
	public Integer getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(Integer apprNo) {
		this.apprNo = apprNo;
	}
	/**
	 * @return the apprUserId
	 */
	public String getApprUserId() {
		return apprUserId;
	}
	/**
	 * @param apprUserId the apprUserId to set
	 */
	public void setApprUserId(String apprUserId) {
		this.apprUserId = apprUserId;
	}
	/**
	 * @return the apprUserNm
	 */
	public String getApprUserNm() {
		return apprUserNm;
	}
	/**
	 * @param apprUserNm the apprUserNm to set
	 */
	public void setApprUserNm(String apprUserNm) {
		this.apprUserNm = apprUserNm;
	}
	/**
	 * @return the substId
	 */
	public String getSubstId() {
		return substId;
	}
	/**
	 * @param substId the substId to set
	 */
	public void setSubstId(String substId) {
		this.substId = substId;
	}
	/**
	 * @return the apprDt
	 */
	public String getApprDt() {
		return apprDt;
	}
	/**
	 * @param apprDt the apprDt to set
	 */
	public void setApprDt(String apprDt) {
		this.apprDt = apprDt;
	}
	/**
	 * @return the prosState
	 */
	public String getProsState() {
		return prosState;
	}
	/**
	 * @param prosState the prosState to set
	 */
	public void setProsState(String prosState) {
		this.prosState = prosState;
	}
	/**
	 * @return the prosStateNm
	 */
	public String getProsStateNm() {
		return prosStateNm;
	}
	/**
	 * @param prosStateNm the prosStateNm to set
	 */
	public void setProsStateNm(String prosStateNm) {
		this.prosStateNm = prosStateNm;
	}
	/**
	 * @return the substNm
	 */
	public String getSubstNm() {
		return substNm;
	}
	/**
	 * @param substNm the substNm to set
	 */
	public void setSubstNm(String substNm) {
		this.substNm = substNm;
	}
	/**
	 * @return the rsfcSe
	 */
	public String getRsfcSe() {
		return rsfcSe;
	}
	/**
	 * @param rsfcSe the rsfcSe to set
	 */
	public void setRsfcSe(String rsfcSe) {
		this.rsfcSe = rsfcSe;
	}
	/**
	 * @return the rsfcSeNm
	 */
	public String getRsfcSeNm() {
		return rsfcSeNm;
	}
	/**
	 * @param rsfcSeNm the rsfcSeNm to set
	 */
	public void setRsfcSeNm(String rsfcSeNm) {
		this.rsfcSeNm = rsfcSeNm;
	}
	/**
	 * @return the apprDegree
	 */
	public Integer getApprDegree() {
		return apprDegree;
	}
	/**
	 * @param apprDegree the apprDegree to set
	 */
	public void setApprDegree(Integer apprDegree) {
		this.apprDegree = apprDegree;
	}
	/**
	 * @return the list
	 */
	public List<ArApprVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<ArApprVO> list) {
		this.list = list;
	}
	/**
	 * @return the reqNo
	 */
	public String getReqNo() {
		return reqNo;
	}
	/**
	 * @param reqNo the reqNo to set
	 */
	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}



}
