package iit.hdLims.rs.service;

import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs05VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;

import egovframework.rte.psl.dataaccess.util.EgovMap;

public interface Rs05Service {

	public List<Rs05VO> selectRs0501Plist(EgovMap map) throws Exception;

	public int rs0501Psave(EgovMap map) throws Exception;

	public List<Rs05VO> selectRs0501Mlist(EgovMap map) throws Exception;

	public int rs0501Msave(EgovMap map) throws Exception;

	public EgovMap selectRsMdumDiar(EgovMap map) throws Exception;

	public List<Rs05VO> selectRsMdumDiarDtl(EgovMap map) throws Exception;

	public List<Rs01VO> selectRs0503Plist(EgovMap map) throws Exception;

	public int rs0502Psave(EgovMap map) throws Exception;

	public boolean cofmRs0502P(EgovMap map) throws Exception;

	public int updateCofmRs0502P(EgovMap map) throws Exception;

}
