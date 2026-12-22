package iit.hdLims.ar.vo;

import java.util.List;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class Ar06VO extends CommonVO {
 
    private List<Ar06VO> updateGridData 	;
    private String testitmCd ;
    private String itmFee ;
    
    

	/**
	 * @return the itmFee
	 */
	public String getItmFee() {
		return itmFee;
	}

	/**
	 * @param itmFee the itmFee to set
	 */
	public void setItmFee(String itmFee) {
		this.itmFee = itmFee;
	}

	/**
	 * @return the testitmCd
	 */
	public String getTestitmCd() {
		return testitmCd;
	}

	/**
	 * @param testitmCd the testitmCd to set
	 */
	public void setTestitmCd(String testitmCd) {
		this.testitmCd = testitmCd;
	}

	/**
	 * @return the updateGridData
	 */
	public List<Ar06VO> getUpdateGridData() {
		return updateGridData;
	}

	/**
	 * @param updateGridData the updateGridData to set
	 */
	public void setUpdateGridData(List<Ar06VO> updateGridData) {
		this.updateGridData = updateGridData;
	}
   
    
}
