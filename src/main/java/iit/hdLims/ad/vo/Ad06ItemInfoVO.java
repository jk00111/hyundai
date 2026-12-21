package iit.hdLims.ad.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import java.util.ArrayList;
import java.util.List;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Ad06ItemInfoVO {
	private String reqNo;
	private String smpNo;
	private String itmCd;
	private Integer mcrnDiarIdx;
	private String reqDtStr;
	private String reqDtEnd;

	public String getReqNo() {
		return reqNo;
	}

	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}

	public String getSmpNo() {
		return smpNo;
	}

	public void setSmpNo(String smpNo) {
		this.smpNo = smpNo;
	}

	public String getItmCd() {
		return itmCd;
	}

	public void setItmCd(String itmCd) {
		this.itmCd = itmCd;
	}

	public Integer getMcrnDiarIdx() {
		return mcrnDiarIdx;
	}

	public void setMcrnDiarIdx(Integer mcrnDiarIdx) {
		this.mcrnDiarIdx = mcrnDiarIdx;
	}

	public String getReqDtStr() {
		return reqDtStr;
	}

	public void setReqDtStr(String reqDtStr) {
		this.reqDtStr = reqDtStr;
	}

	public String getReqDtEnd() {
		return reqDtEnd;
	}

	public void setReqDtEnd(String reqDtEnd) {
		this.reqDtEnd = reqDtEnd;
	}
}