package iit.hdwp.sc.dao;

import java.util.List;

import iit.hdwp.sc.vo.Sc05VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc05DAO extends EgovAbstractMapper {

	public Sc05VO selectSpecVal(EgovMap map) throws Exception {
		//null 처리
		Sc05VO sc05VO = (Sc05VO)CommonUtil.mapToObject(selectOne("sc05.selectSpecVal", map), Sc05VO.class);
		if(sc05VO == null)
			sc05VO = new Sc05VO();
		return sc05VO;
	}

	public int deleteScAtpMsrDtlAll(EgovMap map) throws Exception {
		return delete("sc05.deleteScAtpMsrDtlAll", map);
	}

	public int deleteScAtpMsr(EgovMap map) throws Exception {
		return delete("sc05.deleteScAtpMsr", map);
	}

	public int insertScAtpMsr(EgovMap map) throws Exception {
		return insert("sc05.insertScAtpMsr", map);
	}

	public int deleteScAtpMsrDtl(EgovMap map) throws Exception {
		return delete("sc05.deleteScAtpMsrDtl", map);
	}

	public int insertScAtpMsrDtl(EgovMap map) throws Exception {
		return insert("sc05.insertScAtpMsrDtl", map);
	}

	public int updateScAtpMsrDtl(EgovMap map) throws Exception {
		return update("sc05.updateScAtpMsrDtl", map);
	}

	public Sc05VO selectSc0501IDetail(EgovMap map) throws Exception {
		//null 처리
		Sc05VO sc05VO = (Sc05VO)CommonUtil.mapToObject(selectOne("sc05.selectSc0501IDetail", map), Sc05VO.class);
		if(sc05VO == null)
			sc05VO = new Sc05VO();
		return sc05VO;
	}

	public List<Sc05VO> selectAtpMsrList(EgovMap map) throws Exception {
		return selectList("sc05.selectAtpMsrList", map);
	}

	public List<Sc05VO> selectSc0501IDetailList(EgovMap map) throws Exception {
		return selectList("sc05.selectSc0501IDetailList", map);
	}

	public List<Sc05VO> sc0501ICheckSave(EgovMap map) throws Exception {
		return selectList("sc05.sc0501ICheckSave", map);
	}

}
