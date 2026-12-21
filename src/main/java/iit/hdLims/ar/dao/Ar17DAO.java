package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArReqVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar17DAO extends EgovAbstractMapper {
	public List<ArReqVO> selectListReqReport(EgovMap egovMap){
		return selectList("ar17.selectListReqReport", egovMap);
	}
}
