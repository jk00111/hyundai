package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.ArItmVO;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;


@Repository
public class Ar16DAO extends EgovAbstractMapper {

	public List<ArItmVO> totalSelect(EgovMap egovMap) {
		return selectList("ar16.totalSelect", egovMap);
	}

	public List<ArItmVO> ar16SmpBarcode(EgovMap egovMap) {
		return selectList("ar16.ar16SmpBarcode", egovMap);
	}

}
