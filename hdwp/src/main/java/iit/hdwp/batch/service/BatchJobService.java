package iit.hdwp.batch.service;


public interface BatchJobService {
    void drmDeptJob() throws Exception;

    void drmPositionJob() throws Exception;

    void drmRoleJob() throws Exception;

    void drmUserJob() throws Exception;

    void drmUser2Job() throws Exception;

    void updateSmUserJob() throws Exception;

    void updateNotUseUserJob() throws Exception;

    void deleteSubstUserByEndDate();
}
