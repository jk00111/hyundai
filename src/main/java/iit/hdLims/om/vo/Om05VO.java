package iit.hdLims.om.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown = true)
public class Om05VO extends Om02VO {
    private String ordrFixQy;
	private String cost;
	private String unit;
	private String ordrReqId;
	private String ordrReqNm;
	private String ordrReqDt;
    private String skilId;
	private String skilNm;
	private String substId;
	private String substNm;
	private String skilCnfmDate;
	private String ordrDt;
	private String mtlrChrgNm;
    private String firstSum;
	private String secondSum;
	private String totalCost;
	private String fileyn;
    private List<Om05VO> uptReqGrid;
	private String inCount;
	private String prprStock;
	private String etc;
	private String prdtSpec;
	private String dstr;

 /*****************************************************************************************************/

	public String getOrdrFixQy() {
		return ordrFixQy;
	}

	public void setOrdrFixQy(String ordrFixQy) {
		this.ordrFixQy = ordrFixQy;
	}

	public String getCost() {
		return cost;
	}

	public void setCost(String cost) {
		this.cost = cost;
	}

	public String getUnit() {
		return unit;
	}

	public void setUnit(String unit) {
		this.unit = unit;
	}

	public String getOrdrReqId() {
		return ordrReqId;
	}

	public void setOrdrReqId(String ordrReqId) {
		this.ordrReqId = ordrReqId;
	}

	public String getOrdrReqNm() {
		return ordrReqNm;
	}

	public void setOrdrReqNm(String ordrReqNm) {
		this.ordrReqNm = ordrReqNm;
	}

	public String getOrdrReqDt() {
		return ordrReqDt;
	}

	public void setOrdrReqDt(String ordrReqDt) {
		this.ordrReqDt = ordrReqDt;
	}

	public String getSkilId() {
		return skilId;
	}

	public void setSkilId(String skilId) {
		this.skilId = skilId;
	}

	public String getSkilNm() {
		return skilNm;
	}

	public void setSkilNm(String skilNm) {
		this.skilNm = skilNm;
	}

	public String getSubstId() {
		return substId;
	}

	public void setSubstId(String substId) {
		this.substId = substId;
	}

	public String getSubstNm() {
		return substNm;
	}

	public void setSubstNm(String substNm) {
		this.substNm = substNm;
	}

	public String getSkilCnfmDate() {
		return skilCnfmDate;
	}

	public void setSkilCnfmDate(String skilCnfmDate) {
		this.skilCnfmDate = skilCnfmDate;
	}

	public String getOrdrDt() {
		return ordrDt;
	}

	public void setOrdrDt(String ordrDt) {
		this.ordrDt = ordrDt;
	}

	public String getMtlrChrgNm() {
		return mtlrChrgNm;
	}

	public void setMtlrChrgNm(String mtlrChrgNm) {
		this.mtlrChrgNm = mtlrChrgNm;
	}

	public String getFirstSum() {
		return firstSum;
	}

	public void setFirstSum(String firstSum) {
		this.firstSum = firstSum;
	}

	public String getSecondSum() {
		return secondSum;
	}

	public void setSecondSum(String secondSum) {
		this.secondSum = secondSum;
	}

	public String getTotalCost() {
		return totalCost;
	}

	public void setTotalCost(String totalCost) {
		this.totalCost = totalCost;
	}

	public String getFileyn() {
		return fileyn;
	}

	public void setFileyn(String fileyn) {
		this.fileyn = fileyn;
	}

	public List<Om05VO> getUptReqGrid() {
		return uptReqGrid;
	}

	public void setUptReqGrid(List<Om05VO> uptReqGrid) {
		this.uptReqGrid = uptReqGrid;
	}

	public String getInCount() {
		return inCount;
	}

	public void setInCount(String inCount) {
		this.inCount = inCount;
	}

	public String getPrprStock() {
		return prprStock;
	}

	public void setPrprStock(String prprStock) {
		this.prprStock = prprStock;
	}

	public String getEtc() {
		return etc;
	}

	public void setEtc(String etc) {
		this.etc = etc;
	}

	public String getPrdtSpec() {
		return prdtSpec;
	}

	public void setPrdtSpec(String prdtSpec) {
		this.prdtSpec = prdtSpec;
	}

	public String getDstr() {
		return dstr;
	}

	public void setDstr(String dstr) {
		this.dstr = dstr;
	}
}
