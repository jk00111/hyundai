package iit.hdwp.sc.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.sc.vo.Sc08VO;
import iit.hdwp.util.CommonUtil;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Sc08DAO extends EgovAbstractMapper {
    

	public int deleteScPpmMsrDtlAll(EgovMap map) throws Exception {
		return delete("sc08.deleteScPpmMsrDtlAll", map);
	}

	public int deleteScPpmMsr(EgovMap map) throws Exception {
		return delete("sc08.deleteScPpmMsr", map);
	}

	public int insertScPpmMsr(EgovMap map) throws Exception {
		return insert("sc08.insertScPpmMsr", map);
	}

	public int deleteScPpmMsrDtl(EgovMap map) throws Exception {
		return delete("sc08.deleteScPpmMsrDtl", map);
	}

	public int insertScPpmMsrDtl(EgovMap map) throws Exception {
		return insert("sc08.insertScPpmMsrDtl", map);
	}

	public int updateScPpmMsrDtl(EgovMap map) throws Exception {
		return update("sc08.updateScPpmMsrDtl", map);
	}

	public Sc08VO selectSc0801IDetail(EgovMap map) throws Exception {
		//null 처리
		Sc08VO sc08VO = (Sc08VO)CommonUtil.mapToObject(selectOne("sc08.selectSc0801IDetail", map), Sc08VO.class);
		if(sc08VO == null)
			sc08VO = new Sc08VO();
		return sc08VO;
	}

	public List<Sc08VO> selectPpmMsrList(EgovMap map) throws Exception {
		return selectList("sc08.selectPpmMsrList", map);
	}

	public List<Sc08VO> selectSc0801IDetailList(EgovMap map) throws Exception {
		return selectList("sc08.selectSc0801IDetailList", map);
	}

	public List<Sc08VO> sc0801ICheckSave(EgovMap map) throws Exception {
		return selectList("sc08.sc0801ICheckSave", map);
	}

}
