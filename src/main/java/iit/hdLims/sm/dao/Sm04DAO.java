package iit.hdLims.sm.dao;

import iit.hdLims.sm.vo.Sm04VO;

import java.util.List;

import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sm04DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();
	
	public List<Sm04VO> selectComCode(EgovMap egovMap) {
		return selectList("sm04.selectComCode", egovMap);
	}
	
	public List<Sm04VO> selectComCodeDtl(EgovMap egovMap) {
		return selectList("sm04.selectComCodeDtl", egovMap);
	}
	
	public void insertComCode(EgovMap egovMap) throws Exception {
		insert("sm04.insertComCode", egovMap);

	}

	public void updateComCode(EgovMap egovMap) throws Exception {
		update("sm04.updateComCode", egovMap);
	}
	
	
	public void insertComCodeDtl(EgovMap egovMap) throws Exception {
		insert("sm04.insertComCodeDtl", egovMap);

	}

	public void updateComCodeDtl(EgovMap egovMap) throws Exception {
		update("sm04.updateComCodeDtl", egovMap);
	}
}
