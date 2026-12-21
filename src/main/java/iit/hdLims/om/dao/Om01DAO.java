package iit.hdLims.om.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdLims.om.vo.Om01VO;
import iit.hdLims.om.vo.Om10VO;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Om01DAO extends EgovAbstractMapper {
    public List<Om01VO> selectOm0101MList(EgovMap map) {
        return selectList("om01.selectOm0101MList", map);
    }

    public List<Om10VO> selectOm0102DList(EgovMap map) {
        return selectList("om01.selectOm0102DList", map);
    }

    public EgovMap selectOm0101D(EgovMap map) {
        return selectOne("om01.selectOm0101D", map);
    }

    public int insertOm0101D(EgovMap map) {
        return insert("om01.insertOm0101D", map);
    }

    public int updateOm0101D(EgovMap map) {
        return update("om01.updateOm0101D", map);
    }

    public int updateOm0102Dlst(EgovMap map) {
        return update("om01.updateOm0102Dlst", map);
    }

    public int updateOm0102Dlst_2(EgovMap map) {
        return update("om01.updateOm0102Dlst_2", map);
    }
}
