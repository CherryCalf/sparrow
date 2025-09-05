CREATE DATABASE IF NOT EXISTS `sparrow`
DEFAULT CHARACTER SET utf8mb4
DEFAULT COLLATE utf8mb4_unicode_ci;

USE `sparrow`;

CREATE TABLE `user` (
                        `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，用户唯一标识',
                        `username` VARCHAR(50) NOT NULL UNIQUE COMMENT '登录账号',
                        `password` VARCHAR(255) NOT NULL COMMENT '密码',
                        `role` ENUM('ADMIN', 'STAFF', 'PATIENT') NOT NULL COMMENT '用户角色：ADMIN-管理员, STAFF-医护人员, PATIENT-患者',
                        `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册/创建时间',
                        `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                        `status` ENUM('ACTIVE', 'INACTIVE', 'LOCKED') NOT NULL DEFAULT 'ACTIVE' COMMENT '账户状态：ACTIVE-活跃, INACTIVE-禁用, LOCKED-锁定',
                        PRIMARY KEY (`id`),
                        INDEX `idx_username` (`username`),
                        INDEX `idx_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统用户表';

CREATE TABLE `patient` (
                           `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，会员唯一标识',
                           `user_id` BIGINT NOT NULL UNIQUE COMMENT '外键，关联到user表ID，一个用户只能有一个患者身份',
                           `full_name` VARCHAR(100) NOT NULL COMMENT '患者姓名',
                           `gender` ENUM('MALE', 'FEMALE', 'OTHER') DEFAULT NULL COMMENT '性别',
                           `date_of_birth` DATE DEFAULT NULL COMMENT '出生日期',
                           `phone_number` VARCHAR(20) NOT NULL UNIQUE COMMENT '手机号码',
                           `email` VARCHAR(100) DEFAULT NULL UNIQUE COMMENT '邮箱',
                           `emergency_contact` VARCHAR(100) DEFAULT NULL COMMENT '紧急联系人姓名',
                           `emergency_phone` VARCHAR(20) DEFAULT NULL COMMENT '紧急联系人电话',
                           `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                           `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                           PRIMARY KEY (`id`),
                           FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
                           INDEX `idx_full_name` (`full_name`),
                           INDEX `idx_phone_number` (`phone_number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='会员（患者）信息表';

CREATE TABLE `staff` (
                         `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，医护人员唯一标识',
                         `user_id` BIGINT NOT NULL UNIQUE COMMENT '外键，关联到user表ID，一个用户只能有一个医护身份',
                         `full_name` VARCHAR(100) NOT NULL COMMENT '医护人员姓名',
                         `specialization` VARCHAR(100) DEFAULT NULL COMMENT '专长/科室',
                         `title` VARCHAR(50) DEFAULT NULL COMMENT '职称 (如: 主治医师, 护士长, 牙医)',
                         `phone_number` VARCHAR(20) DEFAULT NULL UNIQUE COMMENT '手机号码',
                         `email` VARCHAR(100) DEFAULT NULL UNIQUE COMMENT '邮箱',
                         `working_days` VARCHAR(7) DEFAULT '1111100' COMMENT '工作日，如1111100表示周一到周五',
                         `start_time` TIME DEFAULT '09:00:00' COMMENT '每日工作开始时间',
                         `end_time` TIME DEFAULT '17:00:00' COMMENT '每日工作结束时间',
                         `break_start` TIME DEFAULT '12:00:00' COMMENT '午休开始时间',
                         `break_end` TIME DEFAULT '13:00:00' COMMENT '午休结束时间',
                         `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                         `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                         PRIMARY KEY (`id`),
                         FOREIGN KEY (`user_id`) REFERENCES `user`(`id`) ON DELETE CASCADE ON UPDATE CASCADE,
                         INDEX `idx_specialization` (`specialization`),
                         INDEX `idx_title` (`title`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='医护人员信息表';

CREATE TABLE `appointment` (
                               `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，预约唯一标识',
                               `patient_id` BIGINT NOT NULL COMMENT '外键，关联到patient表ID',
                               `staff_id` BIGINT NOT NULL COMMENT '外键，关联到staff表ID (预约的医生/护士)',
                               `appointment_date` DATE NOT NULL COMMENT '预约日期',
                               `appointment_time` TIME NOT NULL COMMENT '预约时间点',
                               `service_type` VARCHAR(100) DEFAULT NULL COMMENT '服务类型 (如：洗牙, 补牙)',
                               `status` ENUM('PENDING', 'CONFIRMED', 'COMPLETED', 'CANCELED') NOT NULL DEFAULT 'PENDING' COMMENT '预约状态：PENDING-待确认, CONFIRMED-已确认, COMPLETED-已完成, CANCELED-已取消',
                               `patient_notes` TEXT DEFAULT NULL COMMENT '患者预约时的备注',
                               `staff_notes` TEXT DEFAULT NULL COMMENT '医护人员对预约的备注',
                               `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                               `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                               PRIMARY KEY (`id`),
                               FOREIGN KEY (`patient_id`) REFERENCES `patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
                               FOREIGN KEY (`staff_id`) REFERENCES `staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
                               INDEX `idx_patient_id` (`patient_id`),
                               INDEX `idx_staff_id` (`staff_id`),
                               INDEX `idx_appointment_datetime` (`appointment_date`, `appointment_time`),
                               UNIQUE KEY `uk_patient_staff_datetime` (`patient_id`, `staff_id`, `appointment_date`, `appointment_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='预约信息表';

CREATE TABLE `medical_record` (
                                  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，病例唯一标识',
                                  `patient_id` BIGINT NOT NULL COMMENT '外键，关联到patient表ID',
                                  `staff_id` BIGINT NOT NULL COMMENT '外键，关联到staff表ID (记录病例的医护人员)',
                                  `record_date` DATE NOT NULL COMMENT '记录日期',
                                  `diagnosis` TEXT DEFAULT NULL COMMENT '诊断结果',
                                  `treatment_plan` TEXT DEFAULT NULL COMMENT '治疗方案',
                                  `medication_prescribed` TEXT DEFAULT NULL COMMENT '处方药品信息（可存储JSON或文本）',
                                  `visit_notes` TEXT DEFAULT NULL COMMENT '就诊笔记/详情',
                                  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                  `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                                  PRIMARY KEY (`id`),
                                  FOREIGN KEY (`patient_id`) REFERENCES `patient`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
                                  FOREIGN KEY (`staff_id`) REFERENCES `staff`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
                                  INDEX `idx_patient_id` (`patient_id`),
                                  INDEX `idx_staff_id` (`staff_id`),
                                  INDEX `idx_record_date` (`record_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='病例信息表';

CREATE TABLE `medicine` (
                            `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，药品唯一标识',
                            `name` VARCHAR(255) NOT NULL UNIQUE COMMENT '药品名称',
                            `description` TEXT DEFAULT NULL COMMENT '药品描述',
                            `dosage_form` VARCHAR(100) DEFAULT NULL COMMENT '剂型（如：片剂, 注射液）',
                            `manufacturer` VARCHAR(255) DEFAULT NULL COMMENT '生产厂家',
                            `unit_price` DECIMAL(10, 2) DEFAULT 0.00 COMMENT '单价',
                            `stock_quantity` INT NOT NULL DEFAULT 0 COMMENT '库存数量',
                            `min_stock_alert` INT DEFAULT 10 COMMENT '最低库存预警值',
                            `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                            `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                            PRIMARY KEY (`id`),
                            INDEX `idx_medicine_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='药品信息表';

CREATE TABLE `announcement` (
                                `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键，公告唯一标识',
                                `title` VARCHAR(255) NOT NULL COMMENT '公告标题',
                                `content` TEXT NOT NULL COMMENT '公告内容',
                                `published_by_user_id` BIGINT NOT NULL COMMENT '外键，关联到user表ID (发布公告的用户，通常是ADMIN)',
                                `status` ENUM('DRAFT', 'PUBLISHED', 'ARCHIVED') NOT NULL DEFAULT 'DRAFT' COMMENT '公告状态：DRAFT-草稿, PUBLISHED-已发布, ARCHIVED-已归档',
                                `publish_date` DATE NOT NULL COMMENT '发布日期',
                                `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
                                `updated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '最后更新时间',
                                PRIMARY KEY (`id`),
                                FOREIGN KEY (`published_by_user_id`) REFERENCES `user`(`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
                                INDEX `idx_publish_date` (`publish_date`),
                                INDEX `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='诊所公告表';