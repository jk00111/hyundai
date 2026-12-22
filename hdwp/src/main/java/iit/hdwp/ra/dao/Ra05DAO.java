package iit.hdwp.ra.dao;

import iit.hdwp.ra.vo.Ra05VO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ra05DAO extends EgovAbstractMapper {

	public List<Ra05VO> totalSelect(EgovMap egovMap) {
		return selectList("ra05.totalSelect", egovMap);
	}
}
