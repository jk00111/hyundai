package iit.hdwp.sc.dao;

import iit.hdwp.sc.vo.Sc03VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc03DAO extends EgovAbstractMapper {

	public List<Sc03VO> selectAcitMsrList(EgovMap map) throws Exception {
		return selectList("sc03.selectAcitMsrList", map);
	}

	public EgovMap selectSc0301IDetail(EgovMap map) throws Exception {
		return selectOne("sc03.selectSc0301IDetail", map);
	}

	public List<Sc03VO> selectSc0301IDetailList(EgovMap map) throws Exception {
		return selectList("sc03.selectSc0301IDetailList", map);
	}

	public List<Sc03VO> selectSc0301IBrandList(EgovMap map) throws Exception {
		return selectList("sc03.selectSc0301IBrandList", map);
	}

	public int insertScAcitMsr(EgovMap map) throws Exception {
		return insert("sc03.insertScAcitMsr", map);
	}

	public int updateScAcitMsr(EgovMap map) throws Exception {
		return update("sc03.updateScAcitMsr", map);
	}

	public int insertScAcitMsrDtl(EgovMap map) throws Exception {
		return insert("sc03.insertScAcitMsrDtl", map);
	}

	public int updateScAcitMsrDtl(EgovMap map) throws Exception {
		return update("sc03.updateScAcitMsrDtl", map);
	}

	public int delScAcitMsrDtl(EgovMap map) throws Exception {
		return delete("sc03.delScAcitMsrDtl", map);
	}

	public int deleteScAcitMsr(EgovMap map) throws Exception {
		return delete("sc03.deleteScAcitMsr", map);
	}

	public int deleteScAcitMsrDtlAll(EgovMap map) throws Exception {
		return delete("sc03.deleteScAcitMsrDtlAll", map);
	}

	public List<Sc03VO> sc0301ICheckSave(EgovMap map) throws Exception {
		return selectList("sc03.sc0301ICheckSave", map);
	}

}
