package iit.hdwp.sc.dao;

import iit.hdwp.sc.vo.Sc04VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc04DAO extends EgovAbstractMapper {

	public List<Sc04VO> selectTprtMsrList(EgovMap map) throws Exception {
		return selectList("sc04.selectTprtMsrList", map);
	}

	public Sc04VO selectSc0401IDetail(EgovMap map) throws Exception {
		return (Sc04VO) CommonUtil.mapToObject(selectOne("sc04.selectSc0401IDetail", map), Sc04VO.class);
	}

	public int deleteScTprtMsrDtlAll(EgovMap map) throws Exception {
		return delete("sc04.deleteScTprtMsrDtlAll", map);
	}

	public int deleteScTprtMsr(EgovMap map) throws Exception {
		return delete("sc04.deleteScTprtMsr", map);
	}

	public int updateScTprtMsr(EgovMap map) throws Exception {
		return update("sc04.updateScTprtMsr", map);
	}

	public int insertScTprtMsr(EgovMap map) throws Exception {
		return insert("sc04.insertScTprtMsr", map);
	}

	public int delScTprtMsrDtl(EgovMap map) throws Exception {
		return delete("sc04.delScTprtMsrDtl", map);
	}

	public int insertScTprtMsrDtl(EgovMap map) throws Exception {
		return insert("sc04.insertScTprtMsrDtl", map);
	}

	public int updateScTprtMsrDtl(EgovMap map) throws Exception {
		return update("sc04.updateScTprtMsrDtl", map);
	}

	public List<Sc04VO> selectSc0401IDetailList(EgovMap map) throws Exception {
		return selectList("sc04.selectSc0401IDetailList", map);
	}

	public List<Sc04VO> sc0401ICheckSave(EgovMap map) throws Exception {
		return selectList("sc04.sc0401ICheckSave", map);
	}

}
