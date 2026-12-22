package iit.hdwp.io.dao;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.io.vo.TkawyChkVO;
import iit.hdwp.io.vo.TkawyVO;
import iit.hdwp.util.CommonUtil;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class Io01DAO extends EgovAbstractMapper {
    /**
     * 수검내용 조회
     */
    public TkawyVO selectkawy(EgovMap map) {
        TkawyVO tkawyVO = (TkawyVO) CommonUtil.mapToObject(selectOne("io01.selectTkawy", map), TkawyVO.class);
        List<TkawyChkVO> checkList = selectList("io01.selectListTkawyChk", map);
        tkawyVO.setCheckList(checkList);
        return tkawyVO;
    }

    /**
     * 수검내용 목록 조회
     */
    public List<TkawyVO> selectListkawy(EgovMap map) {
        return selectList("io01.selectListkawy", map);
    }

    /**
     * 집계
     */
    public List<TkawyVO> tkawyCount(EgovMap map) {
        return selectList("io01.tkawyCount", map);
    }

    /**
     * 수검내용 저장
     */
    public TkawyVO saveTkawy(EgovMap map) {
        TkawyVO vo = (TkawyVO) CommonUtil.mapToObject(map, TkawyVO.class);
        update("io01.saveTkawy", map);
        if (vo.getTkawyIdx() == null) {
            vo.setTkawyIdx((Integer) map.get("tkawyIdxKey"));
        }
        List<TkawyChkVO> checkList = (List<TkawyChkVO>) map.get("checkList");
        if (checkList != null && checkList.size() > 0) {
            map.put("tkawyIdx", vo.getTkawyIdx());
            delete("io01.delTkawyChk", map);
            insert("io01.insertTkawyChk", map);
        }

        return vo;
    }

    /**
     * 수검내용 삭제
     */
    public int deleteTkawy(EgovMap map) {
        int delete = delete("io01.deleteTkawy", map);
        return delete;
    }
}
