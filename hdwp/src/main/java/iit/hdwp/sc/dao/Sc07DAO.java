package iit.hdwp.sc.dao;

import iit.hdwp.sc.vo.Sc07VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;


@Repository
public class Sc07DAO extends EgovAbstractMapper {

	/**
	 * 컴플레인 집계
	 * */
	public List<Sc07VO> scAtrCount(EgovMap map) throws Exception {
		return selectList("sc07.scAtrCount", map);
	}

}
